///////////////////////////////////////////////////////////////////////////////
//PROJECT:       Micro-Manager
//SUBSYSTEM:     mmstudio
//-----------------------------------------------------------------------------
//
// AUTHOR:       Nenad Amodaj, nenad@amodaj.com, Dec 1, 2005
//
// COPYRIGHT:    University of California, San Francisco, 2006
// COPYRIGHT:    University of California, San Francisco, 2006
//
// LICENSE:      This file is distributed under the BSD license.
//               License text is included with the source distribution.
//
//               This file is distributed in the hope that it will be useful,
//               but WITHOUT ANY WARRANTY; without even the implied warranty
//               of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
//
//               IN NO EVENT SHALL THE COPYRIGHT OWNER OR
//               CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT,
//               INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES.
//
// CVS:          $Id$

package org.micromanager.internal.dialogs;

import ij.IJ;
import java.awt.Color;
import java.awt.Font;
import java.awt.Insets;
import java.awt.Toolkit;
import java.awt.Window;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Map;
import java.util.UUID;
import javax.swing.BorderFactory;
import javax.swing.ImageIcon;
import javax.swing.JButton;
import javax.swing.JDialog;
import javax.swing.JLabel;
import javax.swing.JPanel;
import javax.swing.JTextArea;
import javax.swing.border.LineBorder;
import net.miginfocom.layout.CC;
import net.miginfocom.layout.LC;
import net.miginfocom.swing.MigLayout;
import org.micromanager.IntroPlugin;
import org.micromanager.Studio;
import org.micromanager.internal.MMStudio;
import org.micromanager.internal.StartupSettings;
import org.micromanager.internal.dialogs.introdialogparts.ConfigSelectionUIController;
import org.micromanager.internal.dialogs.introdialogparts.FastInitializationUIController;
import org.micromanager.internal.dialogs.introdialogparts.ProfileSelectionUIController;
import org.micromanager.internal.utils.I18n;
import org.micromanager.internal.utils.ReportingUtils;
import org.micromanager.profile.internal.UserProfileAdmin;

/**
 * Splash screen and introduction dialog.
 * Opens up at startup and allows selection of the configuration file.
 */
public final class IntroDlg extends JDialog {
   private static final Font DEFAULT_FONT = I18n.uiFont(Font.PLAIN, 10);

   private boolean okFlag_ = true;

   private ProfileSelectionUIController profileController_;
   private ConfigSelectionUIController configController_;
   private UserProfileAdmin admin_;
   private boolean skipProfileSelection_ = false;

   public static String DISCLAIMER_TEXT =
         "本软件免费提供，希望对您有所帮助，但不提供任何明示或暗示的保证，"
               + "包括但不限于适销性或特定用途适用性的保证。在任何情况下，"
               + "版权所有者或贡献者均不对任何直接、间接、偶然、特殊、示例性或后果性损害承担责任。"
               + "\n\n版权所有 加州大学旧金山分校，2005-2020。保留所有权利。";

   public static String SUPPORT_TEXT =
         "Micro-Manager 由 Sandler 基金会和美国国立卫生研究院（NIH）资助，"
               + "目前由 CZI 提供支持。";

   public static String CITATION_TEXT =
         "如果您觉得本软件有用，请在您的出版物中引用 Micro-Manager。";

   /**
    * Shows the Splash screen.
    *
    * @param studio     Instance of MMStudio.  Can not be null.
    * @param versionStr Micro-Manager version, will be displayed for the used.
    */
   public IntroDlg(Studio studio, String versionStr) {
      // Passing null here causes the dialog to have an invisible parent frame that
      // shows up in the task bar.
      super((Window) null);

      super.setIconImage(Toolkit.getDefaultToolkit().getImage(
            getClass().getResource("/org/micromanager/icons/microscope.gif")));
      // Select a plugin to use to customize the dialog.
      Map<String, IntroPlugin> plugins = studio == null
            ? Collections.emptyMap() : studio.plugins().getIntroPlugins();
      IntroPlugin plugin = null;
      if (!plugins.isEmpty()) {
         // Take the alphabetically first intro plugin we see.
         ArrayList<String> names = new ArrayList<>(plugins.keySet());
         Collections.sort(names);
         plugin = plugins.get(names.get(0));
         if (plugins.size() > 1) {
            ReportingUtils.logError("Multiple IntroPlugins found; using " + names.get(0));
         }
      }

      super.setFont(DEFAULT_FONT);
      super.setTitle(I18n.tr("Micro-Manager Startup"));
      super.setName("Intro");
      super.setResizable(false);
      super.setModal(true);
      super.setUndecorated(true);
      if (!IJ.isMacOSX()) {
         ((JPanel) super.getContentPane()).setBorder(BorderFactory.createLineBorder(Color.GRAY));
      }

      JPanel contentsPanel = new JPanel(new MigLayout(
            new LC().insets("0").gridGap("0", "0")));
      JLabel introImage = new JLabel();
      if (plugin == null || plugin.getSplashImage() == null) {
         introImage.setIcon(new ImageIcon(getClass().getResource(
               "/org/micromanager/icons/splash.gif")));
      } else {
         introImage.setIcon(plugin.getSplashImage());
      }
      introImage.setBorder(new LineBorder(Color.black, 1, false));
      contentsPanel.add(introImage, new CC().width("pref:pref:pref").pushX().wrap());

      final JLabel microscopeManagerLabel = new JLabel();
      microscopeManagerLabel.setFont(new Font("", Font.BOLD, 12));
      microscopeManagerLabel.setText(I18n.tr("Micro-Manager Startup Configuration"));
      contentsPanel.add(microscopeManagerLabel, new CC().gapLeft("5").wrap());

      final JLabel versionLabel = new JLabel();
      versionLabel.setFont(DEFAULT_FONT);
      versionLabel.setText(I18n.tr("MMStudio Version ") + versionStr);
      contentsPanel.add(versionLabel, new CC().gapLeft("5").wrap());

      try {
         admin_ = ((MMStudio) studio).profileAdmin();
         profileController_ = ProfileSelectionUIController.create(studio.app(), admin_);
         StartupSettings startupSettings = StartupSettings.create(
               admin_.getNonSavingProfile(admin_.getUUIDOfCurrentProfile()));
         skipProfileSelection_ = startupSettings.shouldSkipProfileSelectionAtStartup();
         if (!skipProfileSelection_) {
            JLabel userProfileLabel = new JLabel(I18n.tr("User Profile:"));
            userProfileLabel.setFont(DEFAULT_FONT);
            contentsPanel.add(userProfileLabel, new CC().gapTop("5").gapLeft("5").wrap());
            contentsPanel.add(profileController_.getUI(), new CC().growX().gapRight("5").wrap());
         }
         final JLabel loadConfigurationLabel = new JLabel();
         loadConfigurationLabel.setFont(DEFAULT_FONT);
         loadConfigurationLabel.setText(I18n.tr("Hardware Configuration File:"));
         contentsPanel.add(loadConfigurationLabel, new CC().gapLeft("5").wrap());

         configController_ = ConfigSelectionUIController.create(admin_);
         contentsPanel.add(configController_.getUI(), new CC().growX().gapRight("5").wrap());

         FastInitializationUIController fastInitializationUIController =
                  FastInitializationUIController.create(admin_);
         if (fastInitializationUIController.getUI() != null) {
            contentsPanel.add(fastInitializationUIController.getUI(), new CC().gapLeft("5").wrap());
         }


      } catch (IOException e) {
         ReportingUtils.showError(e, I18n.tr("访问用户配置文件时出错。"));
      }

      JTextArea welcomeTextArea = new JTextArea() {
         @Override
         public Insets getInsets() {
            return new Insets(10, 10, 10, 10);
         }
      };
      welcomeTextArea.setBorder(BorderFactory.createEtchedBorder());
      welcomeTextArea.setWrapStyleWord(true);
      welcomeTextArea.setText(DISCLAIMER_TEXT + "\n\n" + SUPPORT_TEXT + "\n\n" + CITATION_TEXT);

      welcomeTextArea.setLineWrap(true);
      welcomeTextArea.setFont(DEFAULT_FONT);
      welcomeTextArea.setFocusable(false);
      welcomeTextArea.setEditable(false);
      contentsPanel.add(welcomeTextArea, new CC().gapLeft("5").growX().gapRight("5").wrap());

      final JButton okButton = new JButton();
      okButton.setFont(DEFAULT_FONT);
      okButton.addActionListener(e -> {
         okFlag_ = true;
         setVisible(false);
      });
      okButton.setText(I18n.tr("OK"));
      super.getRootPane().setDefaultButton(okButton);
      okButton.requestFocusInWindow();

      final JButton cancelButton = new JButton();
      cancelButton.setFont(DEFAULT_FONT);
      cancelButton.addActionListener(e -> {
         okFlag_ = false;
         setVisible(false);
      });
      cancelButton.setText(I18n.tr("Cancel"));

      contentsPanel.add(okButton,
            new CC().split().alignX("right").sizeGroup("btns").tag("ok"));
      contentsPanel.add(cancelButton,
            new CC().alignX("right").sizeGroup("btns").tag("cancel"));

      super.setLayout(new MigLayout(new LC().fill().insets("0").gridGap("0", "0")));
      super.getContentPane().add(contentsPanel, new CC().grow().push());
      I18n.translateContainer(this);
      super.pack();

      super.setLocationRelativeTo(null);

      super.toFront();
      super.setVisible(true);
   }

   public boolean okChosen() {
      return okFlag_;
   }

   /**
    * Get the UUID of the selected profile.
    *
    * @return UUID of the selected profile.
    */
   public UUID getSelectedProfileUUID() {
      if (skipProfileSelection_) {
         return admin_.getUUIDOfDefaultProfile();
      }
      return profileController_.getSelectedProfileUUID();
   }

   public String getSelectedConfigFilePath() {
      return configController_.getSelectedConfigFilePath();
   }

   /**
    * Main method for testing.
    *
    * @param args command line arguments
    */
   public static void main(String[] args) {
      IntroDlg d = new IntroDlg(null, "VERSION HERE");
      System.out.println("OK = " + d.okChosen());
      System.out.println("Profile = " + d.getSelectedProfileUUID());
      System.out.println("Config = " + d.getSelectedConfigFilePath());
      System.exit(0);
   }
}