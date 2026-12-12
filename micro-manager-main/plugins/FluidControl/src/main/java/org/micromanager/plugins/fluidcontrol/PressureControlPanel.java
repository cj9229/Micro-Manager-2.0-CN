package org.micromanager.plugins.fluidcontrol;

import org.micromanager.internal.utils.I18n;

import javax.swing.JLabel;
import javax.swing.JPanel;
import org.micromanager.Studio;

public class PressureControlPanel extends JPanel {
   private Studio studio_;

   private PressureControlSubPanel[] panelList;

   PressureControlPanel(Studio studio, String[] devices) {
      this.studio_ = studio;

      panelList = new PressureControlSubPanel[devices.length];
      for (int i = 0; i < devices.length; i++) {
         panelList[i] = new PressureControlSubPanel(studio_, devices[i]);
         this.add(panelList[i]);
      }
      if (devices.length == 0) {
         this.add(new JLabel(I18n.tr("No PressurePumps found")));
      }
   }

   public void update() {
      for (PressureControlSubPanel panel : panelList) {
         panel.updatePressure();
      }
   }
}
