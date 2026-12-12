// AUTHOR:       Mark Tsuchida
// COPYRIGHT:    University of California, San Francisco, 2014
// LICENSE:      This file is distributed under the BSD license.
//               License text is included with the source distribution.
//               This file is distributed in the hope that it will be useful,
//               but WITHOUT ANY WARRANTY; without even the implied warranty
//               of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
//               IN NO EVENT SHALL THE COPYRIGHT OWNER OR
//               CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT,
//               INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES.

package org.micromanager.internal.diagnostics.gui;

import org.micromanager.internal.utils.I18n;

import javax.swing.JButton;
import javax.swing.JCheckBox;


class InitialControlPanel extends ControlPanel {
   private final ProblemReportController controller_;

   InitialControlPanel(ProblemReportController controller) {
      controller_ = controller;

      JButton cancelButton = new JButton(I18n.tr("Cancel"));
      cancelButton.addActionListener(e -> controller_.cancelRequested());

      JButton startButton = new JButton(I18n.tr("Generate Report..."));
      startButton.addActionListener(e -> controller_.startLogCapture());

      final JCheckBox crashRobustCheckBox =
            new JCheckBox(I18n.tr("Use crash-robust logging"));
      crashRobustCheckBox.setSelected(controller_.getUseCrashRobustLogging());
      crashRobustCheckBox.setToolTipText(I18n.tr("Prevents lost log entries. "
            + "Uncheck if it masks the problem to be reported."));
      crashRobustCheckBox.addActionListener(
            e -> controller_.setUseCrashRobustLogging(crashRobustCheckBox.isSelected()));

      add(cancelButton, "align left");
      add(startButton, "align right, wrap");
      add(crashRobustCheckBox, "align left, span 2");
   }
}
