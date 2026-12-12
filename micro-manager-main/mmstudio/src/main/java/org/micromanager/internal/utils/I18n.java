///////////////////////////////////////////////////////////////////////////////
// PROJECT:       Micro-Manager
// SUBSYSTEM:     mmstudio
//-----------------------------------------------------------------------------
// 简体中文界面文本映射。
// 原项目没有 i18n 机制，UI 文本均为源码中的字面量。本类集中维护"英文 -> 中文"映射，
// 只在显示层做替换；设备名、属性键、配置值等内部标识一律不翻译，以保证兼容性。
// 如需关闭汉化，可在启动时加 JVM 参数 -Dmm.i18n=false。
///////////////////////////////////////////////////////////////////////////////

package org.micromanager.internal.utils;

import java.awt.Component;
import java.awt.Container;
import java.awt.Font;
import java.awt.GraphicsEnvironment;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import javax.swing.AbstractButton;
import javax.swing.JLabel;
import javax.swing.JTabbedPane;
import javax.swing.JTable;
import javax.swing.UIManager;
import javax.swing.table.TableColumn;

public final class I18n {
   private static final Map<String, String> DICTIONARY = new HashMap<>();
   private static final boolean ENABLED =
         !"false".equalsIgnoreCase(System.getProperty("mm.i18n", "true"));

   /** 界面统一使用的中文字体族；优先微软雅黑，逐级回退到系统逻辑字体。 */
   public static final String UI_FONT_FAMILY = pickChineseFontFamily();

   /** Swing 中需要覆盖的字体键，用于把默认字体替换为含中文字形的字体。 */
   private static final String[] FONT_KEYS = {
      "Label.font", "Button.font", "ToggleButton.font", "RadioButton.font",
      "CheckBox.font", "ColorChooser.font", "ComboBox.font", "MenuBar.font",
      "MenuItem.font", "Menu.font", "CheckBoxMenuItem.font",
      "RadioButtonMenuItem.font", "PopupMenu.font", "TextField.font",
      "PasswordField.font", "TextArea.font", "TextPane.font", "EditorPane.font",
      "FormattedTextField.font", "Spinner.font", "Table.font", "TableHeader.font",
      "TitledBorder.font", "ToolBar.font", "ToolTip.font", "Tree.font",
      "List.font", "TabbedPane.font", "OptionPane.font", "Panel.font",
      "ProgressBar.font", "ScrollPane.font", "SplitPane.font", "Viewport.font",
      "InternalFrame.font", "InternalFrameTitlePane.font", "DesktopPane.font",
      "Slider.font", "ScrollBar.font", "RootPane.font", "FileChooser.font"
   };

   /** 用统一中文字体创建 Font。 */
   public static Font uiFont(int style, int size) {
      return new Font(UI_FONT_FAMILY, style, size);
   }

   /**
    * 安装 Swing 全局默认字体。必须在设置 LookAndFeel 之后、创建任何界面组件之前调用。
    * 否则 Arial 等不含中文字形的字体会把中文渲染成方块。
    */
   public static void installChineseFont() {
      if (!ENABLED) {
         return;
      }
      for (String key : FONT_KEYS) {
         Object current = UIManager.get(key);
         int size = 12;
         int style = Font.PLAIN;
         if (current instanceof Font) {
            size = ((Font) current).getSize();
            style = ((Font) current).getStyle();
         }
         UIManager.put(key, new Font(UI_FONT_FAMILY, style, size));
      }
   }

   private static String pickChineseFontFamily() {
      String[] preferred = {
         "Microsoft YaHei UI", "Microsoft YaHei", "Microsoft YaHei Light",
         "SimHei", "SimSun", "NSimSun", "FangSong", "KaiTi", "Dialog"
      };
      try {
         Set<String> names = new HashSet<>();
         for (String name : GraphicsEnvironment.getLocalGraphicsEnvironment()
               .getAvailableFontFamilyNames()) {
            names.add(name);
         }
         for (String candidate : preferred) {
            if (names.contains(candidate)) {
               return candidate;
            }
         }
      } catch (Throwable t) {
         // 忽略，回退到逻辑字体
      }
      return Font.SANS_SERIF;
   }

   static {
      // ---------- 通用 ----------
      put("OK", "确定");
      put("Cancel", "取消");
      put("Yes", "是");
      put("No", "否");
      put("Close", "关闭");
      put("Open", "打开");
      put("Save", "保存");
      put("Save As...", "另存为...");
      put("Discard", "放弃");
      put("Refresh", "刷新");
      put("Exit", "退出");
      put("Delete...", "删除...");
      put("Reset", "重置");
      put("Apply", "应用");
      put("Add", "添加");
      put("Remove", "移除");
      put("Select", "选择");
      put("Browse...", "浏览...");
      put("Error", "错误");
      put("Warning", "警告");
      put("Information", "信息");
      put("Loading...", "正在加载...");
      put("(none)", "（无）");

      // ---------- 菜单栏 ----------
      put("File", "文件");
      put("Edit", "编辑");
      put("Tools", "工具");
      put("Devices", "设备");
      put("Window", "窗口");
      put("Help", "帮助");
      put("Image", "图像");

      // ---------- 文件菜单 ----------
      put("Open (Virtual)...", "打开（虚拟）...");
      put("Open (RAM)...", "打开（内存）...");
      put("Open (SciFIO)...", "打开（SciFIO）...");
      put("Close All Images...", "关闭所有图像...");
      put("Open Recent (Virtual)", "打开最近的文件（虚拟）");
      put("Open Recent (RAM)", "打开最近的文件（内存）");
      put("Virtual", "虚拟");
      put("RAM", "内存");
      put("Please select an image data set", "请选择图像数据集");
      put("Unable to load images", "无法加载图像");
      put("Unable to load any images; file may be invalid.",
            "无法加载任何图像；文件可能无效。");
      put("Unable to load any images; file may be invalid or missing.",
            "无法加载任何图像；文件可能无效或缺失。");
      put("There was an error when opening data", "打开数据时出错");
      put("There was an error while opening data", "打开数据时出错");

      // ---------- 工具菜单 ----------
      put("Refresh GUI", "刷新界面");
      put("Script Panel...", "脚本面板...");
      put("Shortcuts...", "快捷键...");
      put("Messages...", "消息...");
      put("Stage Control...", "载物台控制...");
      put("Mouse Moves Stage (Use Hand Tool)", "鼠标移动载物台（使用手形工具）");
      put("Stage Position List...", "载物台位置列表...");
      put("Multi-Dimensional Acquisition...", "多维采集...");
      put("Options...", "选项...");
      put("Quick Access Panels", "快捷面板");
      put("Create New Panel", "创建新面板");
      put("Show all", "显示全部");
      put("Save Settings...", "保存设置...");
      put("Load Settings...", "加载设置...");
      put("Refresh all GUI controls directly from the hardware",
            "直接从硬件刷新所有界面控件");
      put("Open Micro-Manager script editor window", "打开 Micro-Manager 脚本编辑器窗口");
      put("Create keyboard shortcuts to activate image acquisition, "
            + "mark positions, or run custom scripts",
            "创建键盘快捷键以执行图像采集、标记位置或运行自定义脚本");
      put("Show the Messages window", "显示消息窗口");
      put("Control the stage position with a virtual joystick", "使用虚拟摇杆控制载物台位置");
      put("When enabled, double clicking or dragging in the snap/live\n"
            + "window moves the XY-stage. Requires the hand tool.",
            "启用后，在快照/实时窗口中双击或拖动可移动 XY 载物台。需要使用手形工具。");
      put("Open the stage position list window", "打开载物台位置列表窗口");
      put("Open multi-dimensional acquisition setup window", "打开多维采集设置窗口");
      put("Set a variety of Micro-Manager configuration options",
            "设置各种 Micro-Manager 配置选项");
      put("Create a new Quick Access Panel, for easy access to commonly-used controls.",
            "创建新的快捷面板，方便访问常用控件。");
      put("Delete this panel", "删除此面板");
      put("Show all Quick Access Panels; create a new one if necessary",
            "显示所有快捷面板；必要时创建新的面板");
      put("Save the Quick Access Panel settings to a file for use elsewhere",
            "将快捷面板设置保存到文件以便在其他地方使用");
      put("Load saved settings from a file", "从文件加载已保存的设置");

      // ---------- 设备菜单 ----------
      put("Device Property Browser...", "设备属性浏览器...");
      put("Hardware Configuration Wizard...", "硬件配置向导...");
      put("Load Hardware Configuration...", "加载硬件配置...");
      put("Reload Hardware Configuration", "重新加载硬件配置");
      put("Switch Hardware Configuration", "切换硬件配置");
      put("Save Hardware Configuration As...", "另存硬件配置...");
      put("Pixel Size Calibration...", "像素尺寸校准...");
      put("View and set device states and features", "查看和设置设备状态与功能");
      put("Set up hardware devices or modify an existing hardware configuration",
            "设置硬件设备或修改现有硬件配置");
      put("Load hardware setup from a file", "从文件加载硬件设置");
      put("Reload the current hardware configuration and initialize device control",
            "重新加载当前硬件配置并初始化设备控制");
      put("Switch to a recently used hardware configuration",
            "切换到最近使用的硬件配置");
      put("Save the current hardware configuration", "保存当前硬件配置");
      put("Define pixel sizes and how they depend on hardware state",
            "定义像素尺寸及其与硬件状态的关系");
      put("Load a Configuration File", "加载配置文件");
      put("Save Hardware Configuration?", "保存硬件配置？");
      put("Loading wizard; please wait...", "正在加载向导，请稍候...");
      put("Failed to launch Hardware Configuration Wizard", "启动硬件配置向导失败");

      // ---------- 主窗口 ----------
      put("Imaging settings", "成像设置");
      put("Exposure [ms]", "曝光时间 [毫秒]");
      put("Changroup", "通道组");
      put("Binning", "像素合并");
      put("Shutter", "快门");
      put("Configuration settings", "配置设置");
      put("Save current presets to the configuration file", "将当前预设保存到配置文件");
      put("Album", "相册");
      put("Acquire single frame and add to an album", "采集单帧并添加到相册");
      put("You have messages requesting your attention. Click to show the Messages window.",
            "您有需要注意的消息。单击显示消息窗口。");
      put("Profile: ", "配置文件：");
      put("Config File: ", "配置文件：");
      put("ROI", "感兴趣区域");
      put("Set Region Of Interest to selected rectangle", "将感兴趣区域设置为选中的矩形");
      put("Halve the width and height of the current Region of Interest "
            + "(right-click to crop to a region of the camera chip)",
            "将当前感兴趣区域的宽度和高度减半（右键单击可裁剪到相机芯片区域）");
      put("Reset Region of Interest to full frame", "将感兴趣区域重置为全幅");
      put("Stage", "载物台");
      put("Control the current stage with a virtual joystick", "使用虚拟摇杆控制当前载物台");
      put("When set, you can double-click on the Snap/Live view to move the stage. "
            + "Requires pixel sizes to be set (see Pixel Calibration), "
            + "and that you use the hand tool.",
            "启用后，可在“快照/实时”视图中双击移动载物台。需要设置像素尺寸"
            + "（请参阅像素校准）并使用手形工具。");
      put("Show the Stage Position List dialog", "显示载物台位置列表对话框");
      put("Autofocus", "自动对焦");
      put("Autofocus now", "立即自动对焦");
      put("Lock autofocus", "锁定自动对焦");
      put("Unlock autofocus", "解锁自动对焦");
      put("Set autofocus options", "设置自动对焦选项");
      put("Specify...", "指定...");
      put("About Crop Presets...", "关于裁剪预设...");
      put("Type an exact Region of Interest, in camera chip coordinates",
            "以相机芯片坐标输入精确的感兴趣区域");
      put("Explain the crop presets file and where it lives",
            "说明裁剪预设文件及其位置");
      put("About Crop Presets", "关于裁剪预设");
      put("Crop Presets", "裁剪预设");
      put("Create Example File", "创建示例文件");
      put("Acquire data", "采集数据");
      put("Show various data acquisition dialogs", "显示各种数据采集对话框");
      put("Snap", "拍照");
      put("Live", "实时");
      put("Stop Live", "停止实时");
      put("Close All", "全部关闭");
      put("Multi-D Acq.", "多维采集");
      put("Plugins", "插件");
      put("Group", "组");
      put("Preset", "预设");
      put("Group:", "组：");
      put("Preset:", "预设：");
      put("Auto", "自动");
      put("Edit", "编辑");
      put("Image info (from camera): %s X %s X %s bytes, "
            + "Intensity range: %s bits, %s nm/px",
            "图像信息（来自相机）：%s X %s X %s 字节，强度范围：%s 位，%s 纳米/像素");

      // ---------- 选项对话框 ----------
      put("Micro-Manager Options", "Micro-Manager 选项");
      put("Enable debug logging", "启用调试日志记录");
      put("Enable verbose logging for troubleshooting and debugging",
            "启用详细日志记录以进行故障排除和调试");
      put("Always use the default user profile", "始终使用默认用户配置文件");
      put("Always use the default user profile; "
            + "no prompt will be displayed to select a profile at startup.",
            "始终使用默认用户配置文件；启动时不会提示选择配置文件。");
      put("Ask for config file at startup", "启动时询问配置文件");
      put("Delete log files after", "在此天数后删除日志文件");
      put("Delete Log Files Now", "立即删除日志文件");
      put("Delete all CoreLog files except for the current one",
            "删除除当前文件外的所有 CoreLog 文件");
      put("Delete Log Files", "删除日志文件");
      put("Reset Preferences", "重置首选项");
      put("Clear all preference settings and restore defaults", "清除所有首选项设置并恢复默认值");
      put("Reset all preference settings?", "重置所有首选项设置？");
      put("Close app when quitting MM", "退出 MM 时关闭应用程序");
      put("Create metadata.txt file with Image Stack Files",
            "使用图像堆栈文件创建 metadata.txt 文件");
      put("Save XY positions in separate Image Stack Files",
            "将 XY 位置保存在单独的图像堆栈文件中");
      put("Include verbose metadata with MDA images", "在 MDA 图像中包含详细元数据");
      put("Sync exposure between Main and MDA windows", "同步主窗口和 MDA 窗口之间的曝光");
      put("Snap after ROI button", "设置 ROI 后自动拍照");
      put("Hide MDA display", "隐藏 MDA 显示");
      put("Use new Acquisition Engine (experimental)", "使用新的采集引擎（实验性）");
      put("Show background window", "显示背景窗口");
      put("Run pycro-manager server on port ", "在此端口运行 pycro-manager 服务器：");
      put("Display Background:", "显示背景：");
      put("Sequence Buffer Size:", "序列缓冲区大小：");
      put("Startup Script:", "启动脚本：");
      put("days", "天");

      // ---------- 启动对话框 ----------
      put("Micro-Manager Startup", "Micro-Manager 启动");
      put("Micro-Manager Startup Configuration", "Micro-Manager 启动配置");
      put("MMStudio Version ", "MMStudio 版本 ");
      put("User Profile:", "用户配置文件：");
      put("Hardware Configuration File:", "硬件配置文件：");
      put("Use fast initialization (uncheck when problematic)",
            "使用快速初始化（出现问题时取消勾选）");

      // ---------- 配置向导 ----------
      put("Hardware Configuration Wizard", "硬件配置向导");
      put("Hardware Config Wizard", "硬件配置向导");
      put("Title", "标题");
      put("< Back", "< 上一步");
      put("Next >", "下一步 >");
      put("Finish", "完成");
      put("Step {0} of {1}: {2}", "第 {0} 步，共 {1} 步：{2}");
      put("Save changes to the configuration file?", "是否将更改保存到配置文件？");
      put("Create a config file", "创建配置文件");
      put("Select the configuration file", "选择配置文件");
      put("This wizard will walk you through setting up \u00b5Manager to control "
            + "the hardware in your system.",
            "本向导将引导您设置 \u00b5Manager 以控制您系统中的硬件。");
      put("Create new configuration", "创建新配置");
      put("Modify or explore existing configuration", "修改或浏览现有配置");

      // ---------- 硬件配置向导：第 2 页（设备） ----------
      put("Add or remove devices", "添加或移除设备");
      put("Select devices from the \"Available Devices\" list to include in this configuration.",
            "从“可用设备”列表中选择要包含在此配置中的设备。");
      put("Installed Devices:", "已安装设备：");
      put("Available Devices:", "可用设备：");
      put("List by Module", "按模块列出");
      put("List by Type", "按类型列出");
      put("Devices supported by ", "支持的设备（按 ");
      put("Add...", "添加...");
      put("Edit...", "编辑...");
      put("Peripherals...", "外设...");
      put("Remove", "移除");
      put("Adapter/Module", "适配器/模块");
      put("Description", "描述");
      put("Loading devices, please wait...", "正在加载设备，请稍候...");
      put("Device setup did not work out. Remove from the list?",
            "设备设置未成功。是否从列表中移除？");
      put("device can't be removed!", "设备无法移除！");
      put("Error unloading devices", "卸载设备时出错");
      put("Device failed", "设备失败");
      put("(unavailable)", "（不可用）");
      put("There are no available peripheral devices.", "没有可用的外设设备。");

      // ---------- 硬件配置向导：第 3 页（默认设备） ----------
      put("Select default devices and choose auto-shutter setting",
            "选择默认设备并设置自动快门");
      put("Select the default device, where available, to use for certain important roles.",
            "为某些重要角色选择默认设备（如可用）。");
      put("Default Camera: ", "默认相机：");
      put("Default Shutter: ", "默认快门：");
      put("Default Focus Stage: ", "默认对焦载物台：");
      put("Use Autoshutter By Default", "默认使用自动快门");

      // ---------- 硬件配置向导：第 4 页（延迟） ----------
      put("Set delays for devices without synchronization capabilities",
            "为不支持同步的设备设置延迟");
      put("Set how long to wait for the device to act before \u00b5Manager "
            + "will move on (for example, waiting for a shutter to open before an "
            + "image is snapped). Many devices will determine this automatically; refer "
            + "to the help for more information.",
            "设置 \u00b5Manager 在继续之前等待设备动作的时间（例如，在拍摄图像前等待快门打开）。"
            + "许多设备会自动确定此时间；更多信息请参阅帮助。");
      put("Delay [ms]", "延迟 [毫秒]");
      put("Adapter", "适配器");

      // ---------- 硬件配置向导：第 5 页（位置标签） ----------
      put("Define position labels for state devices", "定义状态设备的位置标签");
      put("Some devices, such as filter wheels and objective turrets, have discrete positions "
            + "that can have names assigned to them. For example, position 1 of a filter wheel "
            + "could be the DAPI channel, position 2 the FITC channel, etc. "
            + "Assign names to positions here.",
            "某些设备（如滤光片轮和物镜转盘）具有离散位置，可以为它们分配名称。"
            + "例如，滤光片轮的位置 1 可以是 DAPI 通道，位置 2 是 FITC 通道，等等。"
            + "在此处为位置分配名称。");
      put("State devices", "状态设备");
      put("State", "状态");
      put("Label", "标签");
      put("Read", "读取");
      put("When possible, reads position names from the device adapter.",
            "尽可能从设备适配器读取位置名称。");
      put("Stage focus directions (advanced)", "载物台对焦方向（高级）");
      put("Positive Toward Sample", "正向朝向样品");
      put("Positive Away From Sample", "正向远离样品");

      // ---------- 硬件配置向导：第 6 页（保存） ----------
      put("Save configuration and exit", "保存配置并退出");
      put("All done! Choose where to save your config file.",
            "全部完成！请选择配置文件的保存位置。");
      put("Filename:", "文件名：");
      put("Select a configuration file name", "选择配置文件名");
      put("All changes are going to be lost!", "所有更改都将丢失！");
      put("any changes exit the wizard without saving the configuration.",
            "任何更改都将不保存配置便退出向导。");
      put("Overwrite ", "覆盖 ");

      // ---------- 通用表头 / 状态 ----------
      put("Name", "名称");
      put("Status", "状态");
      put("Help", "帮助");

      // ---------- 输入校验 ----------
      put("Invalid input", "输入无效");
      put("Value should be between {0} and {1}", "数值应在 {0} 和 {1} 之间");
      put("Please enter an integer.", "请输入整数。");

      // ---------- 帮助菜单 ----------
      put("User's Guide", "用户指南");
      put("Configuration Guide", "配置指南");
      put("Create Problem Report...", "创建问题报告...");
      put("About Micromanager", "关于 Micro-Manager");

      // ---------- 插件菜单分类 ----------
      put("3D (ClearVolume)", "3D（ClearVolume）");
      put("Acquisition Tools", "采集工具");
      put("Analysis", "分析");
      put("Beta", "测试功能");
      put("Developer Tools", "开发者工具");
      put("Device Control", "设备控制");
      put("Live Replay", "实时回放");
      put("Navigation Tools", "导航工具");
      put("On-The-Fly Image Processing", "实时图像处理");
      put("User Interface", "用户界面");

      // ---------- 图像窗口齿轮菜单 ----------
      put("To ImageJ...", "复制到 ImageJ...");
      put("Export Images As Displayed", "按显示效果导出图像");
      put("Line Profile", "线剖面");
   }

   /**
    * 诊断用：把运行期收集到的界面文本追加写入 -Dmm.i18n.dump 指定的文件。
    * 每行格式为 类别 \t 分类 \t 条目。
    */
   public static void dump(String category, String subMenu, String title) {
      String path = System.getProperty("mm.i18n.dump");
      if (path == null || path.isEmpty()) {
         return;
      }
      try {
         String line = category + "\t" + subMenu + "\t" + title + System.lineSeparator();
         java.nio.file.Files.write(
               java.nio.file.Paths.get(path),
               line.getBytes(java.nio.charset.StandardCharsets.UTF_8),
               java.nio.file.StandardOpenOption.CREATE,
               java.nio.file.StandardOpenOption.APPEND);
      } catch (Throwable t) {
         // 诊断代码，失败不影响程序运行
      }
   }

   /** 把英文界面文本翻译为中文；未在字典中的文本原样返回。 */
   public static String tr(String text) {
      if (text == null || !ENABLED) {
         return text;
      }
      String translated = DICTIONARY.get(text);
      return translated == null ? text : translated;
   }

   /**
    * 遍历容器中所有标签、按钮和复选框并翻译其文本与提示。
    * 只处理纯展示控件；文本字段、下拉框、表格等内容不翻译，避免影响数据与配置键。
    */
   public static void translateContainer(Container container) {
      if (!ENABLED || container == null) {
         return;
      }
      for (Component component : container.getComponents()) {
         if (component instanceof AbstractButton) {
            AbstractButton button = (AbstractButton) component;
            button.setText(tr(button.getText()));
            if (button.getToolTipText() != null) {
               button.setToolTipText(tr(button.getToolTipText()));
            }
         } else if (component instanceof JLabel) {
            JLabel label = (JLabel) component;
            label.setText(tr(label.getText()));
            if (label.getToolTipText() != null) {
               label.setToolTipText(tr(label.getToolTipText()));
            }
         } else if (component instanceof JTable) {
            JTable table = (JTable) component;
            for (int i = 0; i < table.getColumnModel().getColumnCount(); i++) {
               TableColumn column = table.getColumnModel().getColumn(i);
               Object header = column.getHeaderValue();
               if (header instanceof String) {
                  column.setHeaderValue(tr((String) header));
               }
            }
         } else if (component instanceof JTabbedPane) {
            JTabbedPane tabs = (JTabbedPane) component;
            for (int i = 0; i < tabs.getTabCount(); i++) {
               tabs.setTitleAt(i, tr(tabs.getTitleAt(i)));
            }
         }
         if (component instanceof Container) {
            translateContainer((Container) component);
         }
      }
   }

      // ---------- other UI text (generated by tools/apply_zh.ps1) ----------
   static {
      put(" Website & Docs: https://micro-manager.org\n Support:        https://forum.image.sc\n                 (tag micro-manager)",
            " 网站与文档：https://micro-manager.org\n 支持论坛：      https://forum.image.sc\n                 （请标注 micro-manager）");
      put(" from ", " 从 ");
      put(" to ", " 到 ");
      put("(Ignore", "（忽略");
      put("(Size:", "（尺寸：");
      put(")", "）");
      put("<HTML><font color=\"#70A3CC\" size = \"3\"><u>Which to use?</u></font></HTML>",
            "<HTML><font color=\"#70A3CC\" size = \"3\"><u>该选哪个？</u></font></HTML>");
      put("<HTML><font color=\"#70A3CC\" size = \"3\">Which to use?</font></HTML>",
            "<HTML><font color=\"#70A3CC\" size = \"3\">该选哪个？</font></HTML>");
      put("<html><b>Camera</b></html>", "<html><b>相机</b></html>");
      put("<html><b>Dataset</b></html>", "<html><b>数据集</b></html>");
      put("<html><body><p style='width: 400px;'>是否删除 ", "<html><body><p style='width: 400px;'>是否删除 ");
      put("<html><body>Export a series of images from your dataset. The images will be exactly as currently<br>drawn on your display, including histogram scaling, zoom, overlays, etc. Note that<br>this does not preserve the raw data, nor any metadata.</body></html>",
            "<html><body>从数据集中导出一系列图像。图像将完全按照当前<br>在显示中的样子绘制，包括直方图缩放、缩放、叠加层等。请注意<br>这不会保留原始数据，也不会保留任何元数据。</body></html>");
      put("<html><body>The \"channel\" axis is unavailable as the display is in composite mode.</body></html>",
            "<html><body>显示处于合成模式，无法使用 \"channel\" 轴。</body></html>");
      put("<html><body>The version of ImageJ you are running may not be compatible with<br>this version of Micro-Manager.<br>You are running ImageJ ",
            "<html><body>您正在运行的 ImageJ 版本可能与<br>此版本的 Micro-Manager 不兼容。<br>您正在运行 ImageJ ");
      put("<html><div width=\"125\" style=\"font-size: small\">Enabled processors in the pipeline are applied in order to images acquired by the camera.</div></html>",
            "<html><div width=\"125\" style=\"font-size: small\">处理流程中启用的处理器会按顺序应用于相机采集的图像。</div></html>");
      put("<html><left>Angles between camera and Z-stage. Light Sheet Only. Set 0.0 unless needed.</left></html>",
            "<html><left>相机与 Z 轴载物台之间的夹角。仅用于光片。除非需要，否则设为 0.0。</left></html>");
      put("<html><left>Optimal Z step for this PixelSize configuration.  Shown in the MDA window.</left></html>",
            "<html><left>该像素尺寸配置的最佳 Z 步长。显示在多维采集窗口中。</left></html>");
      put("<html><p>Add offsets to the currently-selected stage positions.</p></html>",
            "<html><p>为当前选中的载物台位置添加偏移。</p></html>");
      put("<html>Affine transforms define the relation between <br> camera and stage movement</html>",
            "<html>仿射变换定义相机与载物台运动之间的关系</html>");
      put("<html>Drag controls into the grid above to add them to the panel.<br>Click on grid lines to add or remove dividers. Right-click<br>  on a control in the grid to customize its icon (when possible).</html>",
            "<html>将控件拖到上方网格中即可添加到面板。<br>单击网格线可添加或移除分隔线。右键单击<br>网格中的控件可自定义其图标（如可行）。</html>");
      put("<html>Enables parallel initialization of hardware, which is faster. <br />Use this unless you run into errors while initializing the hardware.</html>",
            "<html>启用硬件并行初始化，速度更快。<br />除非初始化硬件时出错，否则建议使用此选项。</html>");
      put("<html>If you've found this software useful, please <a href=\"https://micro-manager.org/wiki/Citing_Micro-Manager\">cite Micro-Manager</a> in your publications.",
            "<html>如果您觉得本软件有用，请在论文中<a href=\"https://micro-manager.org/wiki/Citing_Micro-Manager\">引用 Micro-Manager</a>。");
      put("<html>It looks like this config group contains a property that<br>controls whether or not a shutter is open. If you intend<br>to use this config group to control the current channel,<br>you should be aware that including shutter state properties<br>can lead to bad interactions with the autoshutter system.<br>If you want to use different shutters for different channel<br>presets, you should use the Core-Shutter property.<br><br>Would you like to remove the shutter state property from<br>this config group?</html>",
            "<html>此配置组似乎包含一个控制光闸开合的属性。<br>如果您打算用此配置组控制当前通道，<br>请注意：包含光闸状态属性<br>可能与自动光闸系统产生不良交互。<br>如果要为不同通道预设使用不同光闸，<br>应使用 Core-Shutter 属性。<br><br>是否从此配置组中移除<br>光闸状态属性？</html>");
      put("<html>Multi-D<br>Acq.</html>", "<html>多维<br>采集</html>");
      put("<html>Rebuild the histogram range from the image being displayed.<br>Use after editing an axis end, which pins the range, or after<br>an unusual image has widened it.</html>",
            "<html>按当前显示的图像重建直方图范围。<br>在编辑轴端点（会锁定范围）之后使用，<br>或在异常图像使范围变宽之后使用。</html>");
      put("<html>Select the hardware configuration to load.<br />Use the \"...\" button to browse for the configuration file.</html>",
            "<html>选择要加载的硬件配置。<br />使用 \"...\" 按钮浏览配置文件。</html>");
      put("<html>Select the user profile for this session.<br />Settings and preferences are saved in each user profile.</html>",
            "<html>选择本次会话使用的用户配置文件。<br />设置和首选项保存在各自的用户配置文件中。</html>");
      put("<html>This dialog allows you to process an existing dataset, either<br>one that is currently loaded or one that is saved to disk.</html>",
            "<html>此对话框用于处理已有数据集，<br>可以是当前已加载的，也可以是保存到磁盘的。</html>");
      put("<html>This plugin measures the size of the current camera's pixels at the sample plane.<br><br>To calibrate:<br><ol><li>Make sure you are using a correctly calibrated motorized xy stage.</li><li>Choose a nonperiodic specimen (e.g., a cell) and adjust <br>your illumination and focus until you obtain crisp, high-contrast images. <li>Press Start (below).</li></ol></html>",
            "<html>此插件测量当前相机像素在样品平面的尺寸。<br><br>校准步骤：<br><ol><li>确保正在使用已正确校准的电动 XY 载物台。</li><li>选择一个非周期性样品（例如细胞），并调整<br>照明与对焦，直到获得清晰、高对比度的图像。<li>按下方“开始”。</li></ol></html>");
      put("<html>This tab allows you to set custom time intervals between successive frames. The above table shows the list of time intervals currently supplied to Micromanager, as well as their indices and the expected elapsed time at the start of collection of each frame.  Each time interval represents the minimum delay from the start of the previous frame to the start of the current one.  The interval corresponding to frame 0 is the delay before the start of  acquisition, and should be set to 0 ms unless such a delay is desired.  Note  that the actual intervals between frames and the actual elapsed times may  exceed the values listed here, depending on the speed with which the hardware  can acquire images.  Intervals can be typed in manually, or created with the \"Create Logarithmic Intervals\" and \"Create Constant Intervals\" buttons. </html>",
            "<html>此选项卡用于设置相邻帧之间的自定义时间间隔。上表列出了当前提供给 Micro-Manager 的时间间隔、其序号以及每帧开始采集时的预计已用时间。每个时间间隔表示从上一帧开始到当前帧开始的最小延迟。第 0 帧对应的时间间隔是采集开始前的延迟，除非确实需要，否则应设为 0 ms。请注意，帧之间的实际间隔和实际已用时间可能超过此处列出的值，具体取决于硬件采集图像的速度。间隔可手动输入，也可通过 \"创建对数间隔\" 和 \"创建等间隔\" 按钮生成。 </html>");
      put("<html>When no position list is selected, the stage position<br>at the time the acquisition is run is used (not the<br>position when this acquisition was added).</html>",
            "<html>未选择位置列表时，使用运行采集时的载物台位置<br>（而不是添加此采集时的位置）。</html>");
      put("A hardware configuration for a profile matching name: ", "已存在名称匹配的硬件配置： ");
      put("A java error has caused Micro-Manager to exit.", "Java 错误导致 Micro-Manager 退出。");
      put("A preset can be applied before running each MDA. (at each time point). Select the Preset Group here.",
            "每次运行多维采集（每个时间点）前可应用一个预设。在此选择预设组。");
      put("A refinement operation is in progress. Wait for it to finish or press Cancel first.",
            "正在进行细化操作。请等待其完成，或先按取消。");
      put("ALERT! Please REMOVE objectives! It may damage lens!", "警告！请取下物镜！否则可能损坏镜头！");
      put("About Micro-Manager", "关于 Micro-Manager");
      put("Acquire images from a series of Z positions", "在多个 Z 位置采集图像");
      put("Acquire images from a series of positions in the XY plane", "在 XY 平面上的一系列位置采集图像");
      put("Acquire images over a repeating time interval", "按重复的时间间隔采集图像");
      put("Acquire!", "开始采集！");
      put("Acquisition Settings File", "采集设置文件");
      put("Acquisition canceled.", "采集已取消。");
      put("Acquisition engine stop request failed", "采集引擎停止请求失败");
      put("Acquisition in progress. Are you sure you want to exit and discard all data?", "正在采集。确定要退出并丢弃所有数据吗？");
      put("Add Background", "添加背景");
      put("Add Offset", "添加偏移");
      put("Add an additional channel", "添加一个通道");
      put("Add an offset to the selected positions.", "为所选位置添加偏移。");
      put("Add offset to stage positions", "为载物台位置添加偏移");
      put("Add one frame", "添加一帧");
      put("Add shortcut to beanshell script in file system", "添加文件系统中 BeanShell 脚本的快捷方式");
      put("Add the current image to the Album collection", "将当前图像添加到相册集");
      put("Add to position list", "添加到位置列表");
      put("Adds point with coordinates of current stage position", "添加以当前载物台坐标表示的点");
      put("Advanced...", "高级...");
      put("Affine Transform (Rotation and Scaling)", "仿射变换（旋转与缩放）");
      put("Album datastore is locked.", "相册数据存储已锁定。");
      put("All", "全部");
      put("Always use the default user profile; no prompt will be displayed to select a profile at startup.",
            "始终使用默认用户配置文件；启动时不再提示选择配置文件。");
      put("An error occurred during autofocus", "自动对焦时出错");
      put("An error occurred while changing autofocus state", "更改自动对焦状态时出错");
      put("An error occurred while getting autofocus state", "获取自动对焦状态时出错");
      put("And at each of these...", "并且在每个上述时间点...");
      put("Apply the current enabled processors to an existing dataset.", "将当前启用的处理器应用于已有数据集。");
      put("Apply the settings from the active viewer to this dialog", "将当前查看器的设置应用到本对话框");
      put("Are you absolutely sure you want to remove all calibrations? (No Undo possible!)", "确定要删除所有校准吗？（无法撤销！）");
      put("Are you sure you want to close all image windows without prompting to save?", "确定要不提示保存就关闭所有图像窗口吗？");
      put("Are you sure you want to close all image windows?", "确定要关闭所有图像窗口吗？");
      put("Are you sure you want to erase\nall positions from the position list?", "确定要清空\n位置列表中的所有位置吗？");
      put("Are you sure you want to remove calibration group ", "确定要删除校准组 ");
      put("Are you sure you want to remove group ", "确定要删除组 ");
      put("Are you sure you want to remove preset ", "确定要删除预设 ");
      put("At least two corners should be set", "至少应设置两个角");
      put("Auto Once", "自动执行一次");
      put("Autofocus properties", "自动对焦属性");
      put("Automatic", "自动");
      put("Autoscale", "自动缩放");
      put("Autostretch", "自动拉伸");
      put("Background color: ", "背景颜色：");
      put("Bring this window to the front", "将此窗口置于最前");
      put("Browse", "浏览");
      put("Browse for a directory to save to", "浏览要保存到的目录");
      put("Calculate", "计算");
      put("Calibrate the XY stage", "校准 XY 载物台");
      put("Calibration failed. Please improve the contrast by adjusting the\nsample, focus and illumination. Also make sure the specimen is\nsecurely immobilized on the stage. When you are ready, press\nStart to try again.",
            "校准失败。请通过调整\n样品、对焦和照明来改善对比度。同时请确保样品\n稳固地固定在载物台上。准备好后，按\n开始重试。");
      put("Cannot Reproduce", "无法复现");
      put("Cannot open file: ", "无法打开文件：");
      put("Cannot start acquisition using the same channel twice", "不能对同一通道重复开始采集");
      put("Cannot start acquisition: previous acquisition still in progress.", "无法开始采集：上一次采集仍在进行中。");
      put("Center Here", "在此居中");
      put("Center the given width and height on the camera chip, filling in X and Y for you",
            "将指定宽度和高度居中于相机芯片，并自动填入 X 和 Y");
      put("Centered", "居中");
      put("Change Preferred Size", "更改首选尺寸");
      put("Channel Color Palette", "通道调色板");
      put("Channel group:", "通道组：");
      put("Clear", "清除");
      put("Clear All", "全部清除");
      put("Clear all positions?", "清空所有位置？");
      put("Close Problem Report", "关闭问题报告");
      put("Color Mode:", "颜色模式：");
      put("Color:", "颜色：");
      put("Columns: ", "列数：");
      put("Comment for the acquisition to be run", "本次采集的备注");
      put("Config", "配置");
      put("Config group: ", "配置组：");
      put("Config preset: ", "配置预设：");
      put("Configure...", "配置...");
      put("Confirm Panel Deletion", "确认删除面板");
      put("Copies the content of all alerts", "复制所有警报的内容");
      put("Copy All", "全部复制");
      put("Couldn't start live mode sequence acquisition", "无法启动实时模式序列采集");
      put("Count:", "次数：");
      put("Create", "创建");
      put("Create Constant Intervals", "创建等间隔");
      put("Create Grid", "创建网格");
      put("Create Logarithmic Intervals", "创建对数间隔");
      put("Create equal interval time points", "创建等间隔时间点");
      put("Create logarithmically spaced time points", "创建对数间隔时间点");
      put("Create new group of properties", "创建新的属性组");
      put("Create new preset (set of values for each property in group)", "创建新预设（组内每个属性的一组取值）");
      put("Create series of equally logarithmically spaced frames", "创建按对数等间隔排列的帧序列");
      put("Create series of equally spaced frames", "创建等间隔的帧序列");
      put("Ctrl-click a tile first", "请先按住 Ctrl 单击一个图像块");
      put("Custom Timepoints Configuration", "自定义时间点配置");
      put("Custom time intervals enabled", "已启用自定义时间间隔");
      put("Dataset Summary Comments:", "数据集摘要备注：");
      put("Delete User Profile...", "删除用户配置文件...");
      put("Delete currently selected group", "删除当前选中的组");
      put("Delete currently selected preset", "删除当前选中的预设");
      put("Delete inner loop", "删除内层循环");
      put("Device Property Browser", "设备属性浏览器");
      put("Device name: ", "设备名称：");
      put("Device or property name:", "设备或属性名称：");
      put("Device type:", "设备类型：");
      put("Device: ", "设备：");
      put("Devices will move to the settings being edited. Please make sure there is no danger of collision.",
            "设备将移动到正在编辑的设置。请确认没有碰撞风险。");
      put("Different Settings at different locations", "不同位置使用不同设置");
      put("Directory root:", "根目录：");
      put("Directory that will contain the new saved data", "用于存放新保存数据的目录");
      put("Disable custom intervals", "禁用自定义时间间隔");
      put("Discard all unsaved contents of this report?", "放弃此报告中所有未保存的内容？");
      put("Dismiss all alerts, removing them from this window.", "关闭所有警报，并将其从此窗口中移除。");
      put("Display Pattern Size", "显示图案尺寸");
      put("Display the processed data in a new image window", "在新图像窗口中显示处理后的数据");
      put("Do not ask me again.", "不要再询问。");
      put("Do not show me this warning again.", "不要再显示此警告。");
      put("Don't remind me again", "不再提醒");
      put("Done", "完成");
      put("Down", "下移");
      put("Drives X and Y stages back to their original positions and zeros their position values",
            "将 X 和 Y 载物台移回原始位置并将位置值归零");
      put("Duplicate Profile...", "复制配置文件...");
      put("Edit Position List...", "编辑位置列表...");
      put("Edit currently selected group", "编辑当前选中的组");
      put("Edit property values for currently selected preset", "编辑当前选中预设的属性值");
      put("Encountered an error reading metadata.  Please report (Help > Report a Problem)",
            "读取元数据时出错。请报告问题（帮助 > 报告问题）");
      put("End Z:", "终止 Z：");
      put("Error accessing user profiles", "访问用户配置文件时出错");
      put("Error displaying the file chooser", "显示文件选择器时出错");
      put("Error reading Micro-Manager profile.  Delete or move ", "读取 Micro-Manager 配置文件出错。请删除或移动 ");
      put("Error saving user profile", "保存用户配置文件时出错");
      put("Error updating Device Property Browser", "更新设备属性浏览器时出错");
      put("Error while closing Shortcuts file", "关闭快捷键文件时出错");
      put("Error while reading in Shortcuts", "读取快捷键时出错");
      put("Error while saving Shortcuts", "保存快捷键时出错");
      put("Exit Full Screen", "退出全屏");
      put("Exit full screen mode", "退出全屏模式");
      put("Explanation", "说明");
      put("Export", "导出");
      put("Export Image Series: ", "导出图像序列：");
      put("Export along ", "沿以下方向导出 ");
      put("Exposure (ms):", "曝光时间（毫秒）：");
      put("Failed to acquire User Profile write lock due to IO error; profiles will be read-only",
            "因 IO 错误无法获取用户配置文件写锁；配置文件将为只读");
      put("Failed to acquire User Profile write lock; profiles will be read-only", "无法获取用户配置文件写锁；配置文件将为只读");
      put("Failed to construct all parts of this pipeline.", "未能构建此处理流程的所有部分。");
      put("Failed to get Z stage position", "无法获取 Z 轴载物台位置");
      put("Failed to get stage position", "无法获取载物台位置");
      put("Failed to load Acquisition setting file", "无法加载采集设置文件");
      put("Failed to load hardware configuration", "无法加载硬件配置");
      put("Failed to load the MMCoreJ_wrap native library", "无法加载 MMCoreJ_wrap 本地库");
      put("Failed to open tiled dataset at ", "无法打开以下位置的拼块数据集：");
      put("Failed to read Script Panel BeanShell startup script", "无法读取脚本面板的 BeanShell 启动脚本");
      put("Failed to save configuration file", "无法保存配置文件");
      put("Failed to save report: ", "保存报告失败：");
      put("Failed to set Fast Init feature in the Core.", "无法在 Core 中设置快速初始化功能。");
      put("Failed to set stage position. Can not calibrate without working stage", "无法设置载物台位置。没有可用的载物台无法校准");
      put("Failed to snap image", "无法拍摄图像");
      put("Failed to stop sequence acquisition. Double-check shutter status.", "无法停止序列采集。请再次检查光闸状态。");
      put("Failed to write image at ", "无法写入图像到：");
      put("Failed to write image to file.", "无法将图像写入文件。");
      put("File ", "文件 ");
      put("File already exists. Overwrite?", "文件已存在。是否覆盖？");
      put("Filename prefix: ", "文件名前缀：");
      put("Find Next", "查找下一个");
      put("Find Previous", "查找上一个");
      put("Find:", "查找：");
      put("Format:", "格式：");
      put("Found weird key in Intended dimensions: ", "在 Intended dimensions 中发现异常键：");
      put("Fullscale", "全量程");
      put("Generate Report...", "生成报告...");
      put("Go To", "转到");
      put("Go to", "转到");
      put("Go to end Z position", "转到终止 Z 位置");
      put("Go to start Z position", "转到起始 Z 位置");
      put("Going back to the original position!", "正在返回原始位置！");
      put("Goto", "转到");
      put("Graph", "图表");
      put("Grid", "网格");
      put("Group Editor", "组编辑器");
      put("Group name:", "组名称：");
      put("GroupOrPreset Name", "组或预设名称");
      put("HUB (parent device):", "集线器（父设备）：");
      put("Halt data acquisition", "停止数据采集");
      put("Height:", "高度：");
      put("Hide Constant Values", "隐藏常量值");
      put("Histogram Update Rate", "直方图刷新速率");
      put("Hold in RAM", "保存在内存中");
      put("How many frames to skip between running autofocus. Autofocus is always run at new stage positions",
            "运行自动对焦之间跳过的帧数。在新的载物台位置总会运行自动对焦");
      put("Ignore zero value pixels in Autostretch and Stats", "在自动拉伸和统计中忽略零值像素");
      put("Image Info here", "此处为图像信息");
      put("Image Inspector...", "图像检查器...");
      put("Image Plane Comments:", "图像平面备注：");
      put("Image Stack File", "图像堆栈文件");
      put("Image info (from camera): %s X %s X %s bytes, Intensity range: %s bits, %s nm/px",
            "图像信息（来自相机）：%s X %s X %s 字节，强度范围：%s 位，%s 纳米/像素");
      put("Image stack file", "图像堆栈文件");
      put("Incompatible version of MMCoreJ_wrap native library", "MMCoreJ_wrap 本地库版本不兼容");
      put("Initialization Properties", "初始化属性");
      put("Input Data:", "输入数据：");
      put("Insert", "插入");
      put("Insert timestamped remark into log:", "在日志中插入带时间戳的备注：");
      put("Inspect:", "检查：");
      put("Instructions go here.", "说明放在这里。");
      put("Insufficent space on disk: no room to write data", "磁盘空间不足：无法写入数据");
      put("Insufficient memory to open dataset. Try opening in virtual mode instead.", "内存不足，无法打开数据集。请改用虚拟模式打开。");
      put("Interpolation:", "插值：");
      put("Interrupt", "中断");
      put("Interval between successive time points.  Setting an interval less than the exposure time will cause micromanager to acquire a 'burst' of images as fast as possible",
            "相邻时间点之间的间隔。设置小于曝光时间的间隔将让 Micro-Manager 以最快速度连续采集一组图像");
      put("Interval between successive time points.  Setting an intervalof 0 will cause micromanager to acquire 'burts' of images as fast as possible",
            "相邻时间点之间的间隔。设置为 0 将让 Micro-Manager 以最快速度连续采集一组图像");
      put("Interval:", "间隔：");
      put("Invalid number of frames or time interval", "帧数或时间间隔无效");
      put("JPopupMenu", "JPopupMenu");
      put("Keep Shutter Open", "保持光闸开启");
      put("Keep shutter open", "保持光闸开启");
      put("Length of interval between first two frames", "前两帧之间的间隔时长");
      put("Length:", "长度：");
      put("Lets you acquire images in multiple channels (groups of properties with multiple preset values",
            "可以按多个通道采集图像（由多个预设值组成的属性组");
      put("Light Sheet Settings", "光片设置");
      put("Line", "直线");
      put("Line profile for ", "线剖面，对象：");
      put("Load acquisition settings", "加载采集设置");
      put("Load position list", "加载位置列表");
      put("Load...", "加载...");
      put("Logarithmic Y Axis", "Y 轴对数刻度");
      put("MB", "MB");
      put("Manage user profiles", "管理用户配置文件");
      put("Manual", "手动");
      put("Mark", "标记");
      put("Measure", "测量");
      put("Merge", "合并");
      put("Micro-Manager", "Micro-Manager");
      put("Micro-Manager ", "Micro-Manager ");
      put("Micro-Manager received no value for the `-profile` startup argument.",
            "Micro-Manager 未收到 `-profile` 启动参数的值。");
      put("Micro-Manager received unknown startup argument: ", "Micro-Manager 收到未知的启动参数：");
      put("Move Down", "下移");
      put("Move Up", "上移");
      put("Move currently selected position down list (lower positions on list are acquired later)",
            "将选中位置在列表中下移（列表中位置越靠后采集越晚）");
      put("Move currently selected position up list (positions higher on list are acquired earlier)",
            "将选中位置在列表中上移（列表中位置越靠前采集越早）");
      put("Moves stage to currently selected position", "将载物台移动到当前选中的位置");
      put("Multi MDA", "多维采集");
      put("Multi-Dimensional Acquisition", "多维采集");
      put("Multipage TIFF storage cannot handle images with axis \"", "多页 TIFF 存储无法处理轴为 \" 的图像");
      put("Multiple ports found, choose one", "找到多个端口，请选择一个");
      put("Must select row(s) to be removed", "必须选择要删除的行");
      put("Mute this message source, so that it will no longer cause the Messages window to be shown if it recurs",
            "不再提示此消息来源，即使再次出现也不再弹出消息窗口");
      put("NDTiff", "NDTiff");
      put("NEW IMAGE", "新图像");
      put("Name prefix:", "名称前缀：");
      put("Name to give to the processed data", "为处理后的数据命名");
      put("New", "新建");
      put("New User Profile", "新建用户配置文件");
      put("New User Profile...", "新建用户配置文件...");
      put("New Window for This Data", "为此数据新建窗口");
      put("No Image yet", "尚无图像");
      put("No autofocus device is selected.", "未选择自动对焦设备。");
      put("No images expected.", "预期没有图像。");
      put("No more channels are available\nin this channel group.", "此通道组中\n没有更多可用的通道。");
      put("No refined points captured yet", "尚未采集到细化点");
      put("No valid ports found", "未找到有效端口");
      put("Not enough space on disk to save the requested image set; acquisition canceled.",
            "磁盘空间不足，无法保存所请求的图像集；采集已取消。");
      put("Number of Frames", "帧数");
      put("Number of points must be a number", "点数必须是数字");
      put("Number of time points to create", "要创建的时间点数量");
      put("NumberFormatException: in Pixel Size config ", "NumberFormatException：像素尺寸配置中 ");
      put("Only ", "仅 ");
      put("Open XY list dialog", "打开 XY 列表对话框");
      put("Open new window to create grid of equally spaced positions", "打开新窗口以创建等间隔位置网格");
      put("Open on launch: ", "启动时打开：");
      put("Open the configuration UI for this panel", "打开此面板的配置界面");
      put("Open this window when messages arrive", "有消息时打开此窗口");
      put("Optimal Z step size", "最佳 Z 步长");
      put("Out of memory to store images: ", "内存不足，无法存储图像：");
      put("Output format:", "输出格式：");
      put("Output format: ", "输出格式：");
      put("Overlap", "重叠");
      put("Overwrite?", "是否覆盖？");
      put("Panel title:", "面板标题：");
      put("Parent: ", "父设备：");
      put("Pattern Size:", "图案尺寸：");
      put("Pattern Type:", "图案类型：");
      put("Pause data acquisition", "暂停数据采集");
      put("Per Channel", "按通道");
      put("Peripheral Devices Setup", "外围设备设置");
      put("Pixel Calibrator", "像素校准器");
      put("Pixel Config Editor", "像素配置编辑器");
      put("Pixel Config Name:", "像素配置名称：");
      put("Pixel Preset Editor", "像素预设编辑器");
      put("Pixel Size Calibration", "像素尺寸校准");
      put("Pixel Size [um]", "像素尺寸 [微米]");
      put("Pixel Size should be a value > 0 (usually 0.1 -1 um).  It should be experimentally determined. ",
            "像素尺寸应为大于 0 的值（通常为 0.1 -1 微米）。应通过实验确定。 ");
      put("Please choose a preset from the ", "请从以下位置选择一个预设：");
      put("Please name the new user profile:", "请为新用户配置文件命名：");
      put("Please provide pixel size calibration data before using this function", "使用此功能前请先提供像素尺寸校准数据");
      put("Points:", "点数：");
      put("Polling Updates", "轮询更新");
      put("Port", "端口");
      put("Port Properties (RS232 Settings)", "端口属性（RS232 设置）");
      put("Position List File", "位置列表文件");
      put("Position:", "位置：");
      put("Preferred Z step size (um)", "首选 Z 步长（微米）");
      put("Prefix", "前缀");
      put("Preparing to Display...", "正在准备显示...");
      put("Preset editor for the \"", "预设编辑器，用于 \"");
      put("Preset name:", "预设名称：");
      put("Prevents lost log entries. Uncheck if it masks the problem to be reported.",
            "防止日志条目丢失。如果它会掩盖要报告的问题，请取消勾选。");
      put("Preview window did not open. Is the exposure time very long?", "预览窗口未打开。曝光时间是否过长？");
      put("Problem Report", "问题报告");
      put("Process Existing Data", "处理已有数据");
      put("Process Old Data", "处理旧数据");
      put("Profile Read Only", "配置文件只读");
      put("Property type:", "属性类型：");
      put("Ratio of elapsed time of consecutive points", "相邻时间点的已用时间比例");
      put("Ratio parameter must be > 1", "比例参数必须大于 1");
      put("Really delete this panel and lose its configuration?", "确实要删除此面板并丢失其配置吗？");
      put("Record the current Z for the ctrl-clicked tile", "记录 Ctrl 单击的图像块当前 Z 值");
      put("Refine Z...", "细化 Z...");
      put("Refresh! ", "刷新！");
      put("Reload Settings", "重新加载设置");
      put("Remove All", "全部移除");
      put("Remove currently selected channel", "移除当前选中的通道");
      put("Remove currently selected shortcut", "移除当前选中的快捷方式");
      put("Removes all positions from list", "从列表中移除所有位置");
      put("Removes currently selected position from list", "从列表中移除当前选中的位置");
      put("Rename Profile...", "重命名配置文件...");
      put("Replace", "替换");
      put("Reset Range", "重置范围");
      put("Rows: ", "行数：");
      put("Run", "运行");
      put("Run Multi MDA", "运行多维采集");
      put("Safe travel radius, um:", "安全移动半径（微米）：");
      put("Save As", "另存为");
      put("Save Directory: ", "保存目录：");
      put("Save Name: ", "保存名称：");
      put("Save as...", "另存为...");
      put("Save current acquisition settings as", "将当前采集设置另存为");
      put("Save data as a Micro-Manager dataset.", "将数据保存为 Micro-Manager 数据集。");
      put("Save position list as", "将位置列表另存为");
      put("Save...", "保存...");
      put("Saving format:", "保存格式：");
      put("Scan COM ports to detect this device", "扫描 COM 端口以检测此设备");
      put("Scan cancelled", "扫描已取消");
      put("Scan completed successfully", "扫描成功完成");
      put("Scan failed", "扫描失败");
      put("Scanning ports...", "正在扫描端口...");
      put("Script Panel", "脚本面板");
      put("Script was changed on disk.  Continue saving anyways?", "脚本已在磁盘上更改。仍要继续保存吗？");
      put("Script was changed on disk.  Re-load from disk?", "脚本已在磁盘上更改。是否从磁盘重新加载？");
      put("Select 3 parameters to specify", "选择要指定的 3 个参数");
      put("Select All", "全选");
      put("Select a hardware configuration file", "选择硬件配置文件");
      put("Select an axis, and set the selected positions' value along that axis to the current stage position.",
            "选择一个轴，并将所选位置在该轴上的值设为当前载物台位置。");
      put("Select method:", "选择方式：");
      put("Select stage device: ", "选择载物台设备：");
      put("Select the image window to inspect", "选择要检查的图像窗口");
      put("Select which configuration group and preset to set when the button is clicked.", "选择单击按钮时要设置的配置组和预设。");
      put("Separate Image Files", "分离的图像文件");
      put("Separate image files", "分离的图像文件");
      put("Set", "设置");
      put("Set Origin", "设置原点");
      put("Set at least two corners first", "请先设置至少两个角");
      put("Set how long to wait for the device to act before \u00b5Manager ", "设置设备动作前等待多长时间，之后 µManager ");
      put("Set start Z to the current Z position", "将起始 Z 设为当前 Z 位置");
      put("Set value as microscope's current Z position", "将当前显微镜 Z 位置设为该值");
      put("ShortCuts", "快捷键");
      put("Show", "显示");
      put("Show All", "显示全部");
      put("Show In New Window", "在新窗口中显示");
      put("Show Label", "显示标签");
      put("Show read-only", "显示只读");
      put("Show read-only properties", "显示只读属性");
      put("Singleplane TIFF series storage cannot handle images with axis \"", "单平面 TIFF 序列存储无法处理轴为 \" 的图像");
      put("Skip frame(s):", "跳过帧数：");
      put("Snap after Move", "移动后拍摄");
      put("Solid", "实线");
      put("Some devices, such as filter wheels and objective turrets, have discrete positions that can have names assigned to them. For example, position 1 of a filter wheel could be the DAPI channel, position 2 the FITC channel, etc. Assign names to positions here.",
            "某些设备（如滤光片轮和物镜转盘）具有可命名的离散位置。例如滤光片轮的位置 1 可以是 DAPI 通道，位置 2 是 FITC 通道等。在此为各位置分配名称。");
      put("Specify 3 of the following 4 parameters", "请指定以下 4 个参数中的 3 个");
      put("Specify all properties affecting pixel size.", "指定所有影响像素尺寸的属性。");
      put("Specify pixel size configuration", "指定像素尺寸配置");
      put("Specify properties in this configuration group:", "指定此配置组中的属性：");
      put("Specify property values for this preset:", "指定此预设的属性值：");
      put("Stage Control", "载物台控制");
      put("Stage Position List", "载物台位置列表");
      put("Start", "开始");
      put("Start Over", "重新开始");
      put("Start Z:", "起始 Z：");
      put("Step size:", "步长：");
      put("Stop", "停止");
      put("Stop Multi MDA", "停止多维采集");
      put("Terminate", "终止");
      put("Test Acquisition", "测试采集");
      put("Test Acquisition of Z and Channels only, and does not save", "仅测试 Z 与通道的采集，不保存数据");
      put("Text:", "文本：");
      put("The Open Source Microscopy Software", "开源显微成像软件");
      put("The selected file does not appear to be a valid executable.\nPlease select the ffmpeg binary.",
            "所选文件似乎不是有效的可执行文件。\n请选择 ffmpeg 可执行文件。");
      put("The specified root directory\n", "指定的根目录\n");
      put("There are no configuration groups available. Please create at least one configuration group before using this control.",
            "没有可用的配置组。使用此控件前请至少创建一个配置组。");
      put("There are no unused ports available!", "没有可用的空闲端口！");
      put("There is only one image available to export.", "只有一张图像可供导出。");
      put("There was an error accessing the selected profile.", "访问所选配置文件时出错。");
      put("There was an error creating the User Profile", "创建用户配置文件时出错");
      put("There was an error deleting the User Profile", "删除用户配置文件时出错");
      put("There was an error determining the selected ROI", "确定所选 ROI 时出错");
      put("There was an error grabbing the image", "获取图像时出错");
      put("There was an error grabbing the images", "获取图像时出错");
      put("There was an error in processing images.", "处理图像时出错。");
      put("There was an error reading the file: ", "读取文件时出错：");
      put("There was an error reading the user profile", "读取用户配置文件时出错");
      put("There was an error while opening the file at ", "打开以下位置的文件时出错：");
      put("Thickness:", "厚度：");
      put("This code needs Micro-Manager version ", "此代码需要 Micro-Manager 版本 ");
      put("This device does not support auto-detection.\nYou have to manually choose port and settings.",
            "此设备不支持自动检测。\n您需要手动选择端口和设置。");
      put("This file cannot be opened because it appears to have \nbeen improperly saved. Would you like Micro-Manger to attempt to fix it?",
            "此文件无法打开，因为它似乎未正确保存。\n是否要 Micro-Manager 尝试修复？");
      put("This function does not work without a camera", "没有相机时此功能不可用");
      put("Tile Creator", "拼块创建器");
      put("Time interval between points", "时间点之间的间隔");
      put("To Front", "置于顶层");
      put("To add a preset to a group, please select the group first, then press the edit button.",
            "要向组中添加预设，请先选择组，再按编辑按钮。");
      put("To edit a group, please select it first, then press the edit button.", "要编辑组，请先选择它，再按编辑按钮。");
      put("To edit a preset, please select the preset first, then press the edit button.", "要编辑预设，请先选择预设，再按编辑按钮。");
      put("To remove a group, select it on the Configurations panel first.", "要删除组，请先在配置面板中选择它。");
      put("To remove a preset, please select a group or preset first, then press the - button.",
            "要删除预设，请先选择组或预设，再按 - 按钮。");
      put("Toggle autofocus on/off", "切换自动对焦开/关");
      put("Total time length", "总时长");
      put("Total time must be greater than interval between first two frames", "总时长必须大于前两帧之间的间隔");
      put("Tried to write image to a finished data set", "尝试将图像写入已完成的数据集");
      put("Two endpoints should be set", "应设置两个端点");
      put("Unable to add image at ", "无法在此处添加图像：");
      put("Unable to continue: at least one device failed.\nTo proceed, either remove the failed device(s) from the list,\nor edit settings until the status reads OK.\n To avoid making any changes exit the wizard without saving the configuration.",
            "无法继续：至少有一个设备失败。\n要继续，请从列表中移除失败的设备，\nor 编辑设置直到状态显示为 OK。\n 若要避免任何更改，请在不保存配置的情况下退出向导。");
      put("Unable to create directory for saving images.", "无法创建用于保存图像的目录。");
      put("Unable to create save directory ", "无法创建保存目录 ");
      put("Unable to load annotation at ", "无法在以下位置加载注释：");
      put("Unable to open the output file: ", "无法打开输出文件：");
      put("Unable to save data to selected location: check that location exists.\nAcquisition canceled.",
            "无法将数据保存到所选位置：请检查该位置是否存在。\n采集已取消。");
      put("Unable to start the new acquisition task: previous acquisition still in progress.",
            "无法启动新的采集任务：上一次采集仍在进行中。");
      put("Unavailable: this camera does not report its chip size", "不可用：此相机未报告其芯片尺寸");
      put("Undefinded", "未定义");
      put("Unknown units supplied for acquisition interval!", "为采集间隔提供了未知单位！");
      put("Unlink", "取消关联");
      put("Up", "上移");
      put("Use ChannelName", "使用通道名");
      put("Use ROI for Histograms and Autostretch", "直方图和自动拉伸使用 ROI");
      put("Use ZStage: ", "使用 Z 载物台：");
      put("Use crash-robust logging", "使用抗崩溃日志");
      put("Use custom intervals", "使用自定义时间间隔");
      put("Use different MDA settings at different positions", "不同位置使用不同的多维采集设置");
      put("Use label in filename", "在文件名中使用标签");
      put("Use proposed Z Step", "使用建议的 Z 步长");
      put("Use:", "使用：");
      put("View Report", "查看报告");
      put("View in full screen mode", "以全屏模式查看");
      put("Waiting for Image...", "正在等待图像...");
      put("When set, you can double-click on the Snap/Live view to move the stage. Requires pixel sizes to be set (see Pixel Calibration), and that you use the hand tool.",
            "启用后，可双击快照/实时显示以移动载物台。需要先设置像素尺寸（见像素校准），并使用手形工具。");
      put("White Balance", "白平衡");
      put("Width:", "宽度：");
      put("X Max", "X 最大值");
      put("X Min", "X 最小值");
      put("X Offset:", "X 偏移：");
      put("X:", "X：");
      put("XY Stage", "XY 载物台");
      put("XY Step size is not a number", "XY 步长不是数字");
      put("Y Max", "Y 最大值");
      put("Y Min", "Y 最小值");
      put("Y Offset:", "Y 偏移：");
      put("Y:", "Y：");
      put("Z Stage", "Z 载物台");
      put("Z-step value is not a number", "Z 步长值不是数字");
      put("Zero or negative number of images requested. Is the overlap larger than the Image Width or Height?",
            "请求的图像数为零或负数。重叠是否大于图像宽度或高度？");
      put("Zoom in", "放大");
      put("Zoom out", "缩小");
      put("\nAcquisition window failed to open due to invalid or corrupted settings.\nTry resetting registry settings to factory defaults (Menu Tools|Options).",
            "\n采集窗口因设置无效或损坏而无法打开。\n请尝试将注册表设置重置为出厂默认值（菜单 工具|选项）。");
      put("\u00B5Manager Warning: ", "µManager 警告：");
      put("\u00B5Manager device detection", "µManager 设备检测");
      put("\u00B5m", "µm");
      put("\u00b5Manager will attempt to automatically detect the ", "µManager 将尝试自动检测 ");
      put("\u00b5m", "µm");
      put("append:", "追加：");
      put("cameras", "相机");
      put("current position (at run time)", "当前位置（运行时）");
      put("debug", "调试");
      put("dx/dz (ratio)", "dx/dz（比值）");
      put("dy/dz (ratio)", "dy/dz（比值）");
      put("from Image", "来自图像");
      put("image display window", "图像显示窗口");
      put("m", "m");
      put("other devices", "其他设备");
      put("pt)", "pt）");
      put("px", "px");
      put("shutters", "光闸");
      put("stages", "载物台");
      put("start", "开始");
      put("stop", "停止");
      put("wheels, turrets, etc.", "滤光片轮、物镜转盘等");
      put("访问用户配置文件时出错。", "访问用户配置文件时出错。");
   }

      // ---------- plugin menu entries (generated by tools/apply_menu_zh.ps1) ----------
   static {
      put("Snap-on-Move Preview", "移动即拍摄预览");
      put("ASI Gamepad", "ASI 手柄");
      put("Micro-Magellan", "Micro-Magellan");
      put("Illuminate LED Array", "Illuminate LED 阵列");
      put("Photon Transfer Curve assistant", "光子转移曲线助手");
      put("PM/QI Auto White Balance", "PM/QI 自动白平衡");
      put("ASI CRISP Control", "ASI CRISP 控制");
      put("pgFocus", "pgFocus");
      put("Fluid control", "流体控制");
      put("Acquire Multiple Regions", "采集多个区域");
      put("Correct Channels...", "校正通道...");
      put("Explorer", "数据浏览");
      put("ASI PLogic Control", "ASI PLogic 控制");
      put("Navigation By Map", "按地图导航");
      put("Intelligent Acquisition", "智能采集");
      put("Sequence Buffer Monitor", "序列缓冲区监视器");
      put("HCS Site Generator", "HCS 位点生成器");
      put("Multi-Andor Control", "多 Andor 控制");
      put("Slide Explorer", "切片浏览");
      put("Projector", "投影器");
      put("ASI diSPIM", "ASI diSPIM");
      put("Paired Stage Control", "双载物台联动控制");
      put("Live Tracking", "实时跟踪");
      put("Live Replay", "实时回放");
      put("3D (ClearVolume)", "3D（ClearVolume）");
      put("Point and Shoot Analysis", "点击即分析");
      put("AutoLase", "AutoLase");
      put("ASI Ring TIRF Control", "ASI 环形 TIRF 控制");
      put("Multi MDA", "多维采集");
      put("EMU", "EMU");
      put("Localization Microscopy", "定位显微");
      put("Realtime Intensity Plots", "实时强度曲线");
      put("Assemble Data", "数据组装");
      put("iSIM", "iSIM");
   }

      // ---------- plugin window text (generated by tools/apply_plugins_zh.ps1) ----------
   static {
      put("                Prepare for instructions!            ", "                准备接收指令！            ");
      put("   Configuration name:", "   配置名称：");
      put("  Total frames:", "  总帧数：");
      put(" < # photons < ", " < 光子数 < ");
      put(" frames", " 帧");
      put(" ms", " 毫秒");
      put(" nm < Width < ", " 纳米 < 宽度 < ");
      put(" um", " 微米");
      put("% overlap between tiles", "图像块间重叠百分比");
      put("(Ch1 - background1 - constant1) / (Ch2 - background2 - constant2)", "（通道1 - 背景1 - 常数1）/（通道2 - 背景2 - 常数2）");
      put("(Each SlideExplorer ROI makes one mosaic.)", "（SlideExplorer 中每个 ROI 生成一幅拼接图。）");
      put("0 ms", "0 毫秒");
      put("0.25 ms", "0.25 毫秒");
      put("1 / (shutter speed):", "1 /（快门速度）：");
      put("2 channel ratio (1/2) plot:", "双通道比值（1/2）曲线：");
      put("2-point", "两点");
      put("2D", "二维");
      put("3D", "三维");
      put("3D Animation Script - ", "三维动画脚本 - ");
      put("<27000-32000>", "<27000-32000>");
      put("<html>", "<html>");
      put("<html>&mu;m above</html>", "<html>上方 &mu;m</html>");
      put("<html>&mu;m below</html>", "<html>下方 &mu;m</html>");
      put("<html><b>Imaging Sites:</b></html", "<html><b>成像位点：</b></html");
      put("<html><b>Plate Format:</b></html>", "<html><b>板格式：</b></html>");
      put("<html><b>Site visit order:</b></html>", "<html><b>位点访问顺序：</b></html>");
      put("<html><body style='width:350px'>The MDA slice (z-stack) settings were changed after this Explorer session started.<br><br>To keep the z-axis consistent across all tiles already acquired, the Explorer will continue using the <b>original slice settings</b> for the rest of this session.<br><br>Start a new Explorer session if you want the updated slice settings to take effect.</body></html>",
            "<html><body style='width:350px'>本次 Explorer 会话开始后，MDA 切片（Z 堆栈）设置已被修改。<br><br>为使已采集的所有图像块在 Z 轴上保持一致，本次会话余下时间将继续沿用<b>原始切片设置</b>。<br><br>若希望新的切片设置生效，请重新开始一次 Explorer 会话。</body></html>");
      put("<html><body><p style='width: 200px;'>", "<html><body><p style='width: 200px;'>");
      put("<html><body>Export a series of images from your dataset. The images will be exactly as currently<br>drawn on your display, including histogram scaling, overlays, etc. Each frame is a tiled<br>composite of the XY, YZ, and XZ views. Note that this does not preserve the raw data.</body></html>",
            "<html><body>从数据集中导出一系列图像。图像将完全按照当前显示的样子绘制，<br>包括直方图缩放、叠加层等。每帧是 XY、YZ、XZ 三个视图拼接而成的<br>合成图。请注意，此操作不会保留原始数据。</body></html>");
      put("<html><body>If you believe your settings would be useful to other labs, please consider sharing<br>the settings file on the &#956;Manager mailing list micro-manager-general@lists.sourceforge.net</body></html>",
            "<html><body>如果您觉得自己的设置对其他实验室有帮助，欢迎把设置文件分享到<br>&#956;Manager 邮件列表 micro-manager-general@lists.sourceforge.net</body></html>");
      put("<html><u>Light Sheet Synchronization</u></html>", "<html><u>光片同步</u></html>");
      put("<html><u>Piezo/Slice Calibration</u></html>", "<html><u>压电/切片校准</u></html>");
      put("<html><u>Step</u></html>", "<html><u>步进</u></html>");
      put("<html>AGC<br>Property: <b>LogAmpAGC</b><br>Serial command: <b>AL X?</b></html>",
            "<html>AGC<br>属性：<b>LogAmpAGC</b><br>串口命令：<b>AL X?</b></html>");
      put("<html>Add the <b>PLogic</b> device from <b>TigerCommHub</b> in the <b>ASITiger</b><br> device adapter using the <u>Hardware Configuration Wizard</u>.</html>",
            "<html>在<u>硬件配置向导</u>中，从 <b>TigerCommHub</b> 添加 <b>PLogic</b><br>设备（属于 <b>ASITiger</b> 设备适配器）。</html>");
      put("<html>Add the CRISP device from the <b>ASIStage</b> or <b>ASITiger</b><br> device adapter in the <u>Hardware Configuration Wizard</u>.</html>",
            "<html>在<u>硬件配置向导</u>中，通过 <b>ASIStage</b> 或 <b>ASITiger</b><br>设备适配器添加 CRISP 设备。</html>");
      put("<html>An ASI scanner with the <b>FAST_CIRCLES</b><br> firmware module is also required.</html>",
            "<html>还需要带 <b>FAST_CIRCLES</b><br>固件模块的 ASI 扫描器。</html>");
      put("<html>Avoid Channel(s) (zero-based)<br/><p style=\"text-align: center;\">eg. 1,2 or 1-5 (no space)</p></html>",
            "<html>跳过的通道（从 0 开始）<br/><p style=\"text-align: center;\">例如 1,2 或 1-5（不要空格）</p></html>");
      put("<html>Barcode or LIMS identifier for this plate.<br>Stored as <i>plateExternalIdentifier</i> in OME metadata.<br>Use this to tie the acquisition to an external tracking system.</html>",
            "<html>此板条的条码或 LIMS 标识。<br>以 <i>plateExternalIdentifier</i> 存入 OME 元数据。<br>用于把本次采集与外部追踪系统关联起来。</html>");
      put("<html>Circular: ", "<html>圆形：");
      put("<html>Focus lock.<br>Property: <b>CRISP State</b><br>Property Value: <b>Lock</b><br>Serial command: <b>LK F=83</b></html>",
            "<html>锁定焦点。<br>属性：<b>CRISP State</b><br>属性值：<b>Lock</b><br>串口命令：<b>LK F=83</b></html>");
      put("<html>Human-readable label for this plate run (e.g. \"Batch-42-A\").<br>Stored as <i>plateName</i> in OME metadata.</html>",
            "<html>此板次的可读标签（如 \"Batch-42-A\"）。<br>以 <i>plateName</i> 存入 OME 元数据。</html>");
      put("<html>Ignore the MDA Z-stack and channel settings; acquire each tile at the<br>current focus position with the current channel preset.</html>",
            "<html>忽略 MDA 的 Z 堆栈与通道设置；在当前焦点位置<br>用当前通道预设采集每个图像块。</html>");
      put("<html>Karl Bellv&eacute;<br>Biomedical Imaging Group<br>Molecular Medicine<br>University of Massachusetts Medical School<br>http://big.umassmed.edu</html>",
            "<html>Karl Bellv&eacute;<br>生物医学成像组<br>分子医学系<br>马萨诸塞大学医学院<br>http://big.umassmed.edu</html>");
      put("<html>Minimum R<sup>2</sup></html>:", "<html>最小 R<sup>2</sup></html>：");
      put("<html>Note: if the image size does not evenly divide<br> the number of splits, then some rows or columns<br>from the source image will be discarded.</html>",
            "<html>注意：如果图像尺寸不能被分割数整除，<br>源图像的部分行或列将被丢弃。</html>");
      put("<html>Offset<br>Property: <b>Lock Offset</b><br>Serial command: <b>LK Z?</b></html>",
            "<html>偏移<br>属性：<b>Lock Offset</b><br>串口命令：<b>LK Z?</b></html>");
      put("<html>Reset the focus offset.<br>Property: <b>CRISP State</b><br>Value: <b>Reset Focus Offset</b><br>Serial command: <b>LK F=111</b></html>",
            "<html>复位焦点偏移。<br>属性：<b>CRISP State</b><br>值：<b>Reset Focus Offset</b><br>串口命令：<b>LK F=111</b></html>");
      put("<html>Rotate/mirror tiles and place them so the stitched image matches the stage frame (lowest stage X,Y at top-left).<br>The correction is derived entirely from the pixel-size <b>affine transform</b>, which encodes the camera's orientation <i>and handedness</i> relative to the stage (including any mirror from imaging through the sample, e.g. from below).<br>If the result comes out <b>mirror-reversed</b>, the affine is missing a reflection term &mdash; recalibrate the pixel-size affine for your optical path rather than expecting this option to add a mirror.</html>",
            "<html>旋转/镜像图像块并摆放，使拼接结果与载物台坐标系一致（载物台 X、Y 最小值位于左上角）。<br>该校正完全来自像素尺寸的<b>仿射变换</b>，其中包含相机相对载物台的方向<i>与手性</i>信息（包括从样品下方成像等造成的镜像）。<br>如果结果出现<b>镜像反转</b>，说明仿射变换缺少反射项 &mdash; 应针对您自己的光路重新校准像素尺寸仿射变换，而不是指望本选项补上一个镜像。</html>");
      put("<html>Save settings to the controller.<br>Property: <b>CRISP State</b><br>Value: <b>Save to Controller</b><br>Serial command: <b>SS Z</b></html>",
            "<html>把设置保存到控制器。<br>属性：<b>CRISP State</b><br>值：<b>Save to Controller</b><br>串口命令：<b>SS Z</b></html>");
      put("<html>Select the current PLogic device.<br>This will query the controller and update the tabs.</html>",
            "<html>选择当前的 PLogic 设备。<br>将查询控制器并刷新各选项卡。</html>");
      put("<html>Set the <b>", "<html>设置 <b>");
      put("<html>Set the intensity of the LED.<br>Property: <b>LED Intensity</b><br>Serial command: <b>UL X</b></html>",
            "<html>设置 LED 的强度。<br>属性：<b>LED Intensity</b><br>串口命令：<b>UL X</b></html>");
      put("<html>Set the loop gain.<br>Property: <b>GainMultiplier</b><br>Serial command: <b>LR T</b></html>",
            "<html>设置环路增益。<br>属性：<b>GainMultiplier</b><br>串口命令：<b>LR T</b></html>");
      put("<html>Set the max focus lock range in millimeters.<br>Property: <b>Max Lock Range(mm)</b><br>Serial command: <b>LR Z</b></html>",
            "<html>设置最大聚焦锁定范围（毫米）。<br>属性：<b>Max Lock Range(mm)</b><br>串口命令：<b>LR Z</b></html>");
      put("<html>Set the number of averages.<br>Property: <b>Number of Averages</b><br>Serial command: <b>RT F</b></html>",
            "<html>设置平均次数。<br>属性：<b>Number of Averages</b><br>串口命令：<b>RT F</b></html>");
      put("<html>Set the objective numerical aperture.<br>Property: <b>Objective NA</b><br>Serial command: <b>LR Y</b></html>",
            "<html>设置物镜数值孔径。<br>属性：<b>Objective NA</b><br>串口命令：<b>LR Y</b></html>");
      put("<html>Set the trajectory update rate in milliseconds.<br>Property: <b>Number of Skips</b><br>Serial command: <b>UL Y</b></html>",
            "<html>设置轨迹更新间隔（毫秒）。<br>属性：<b>Number of Skips</b><br>串口命令：<b>UL Y</b></html>");
      put("<html>Step 1 in the calibration routine.<br>Property: <b>CRISP State</b><br>Property Value: <b>loG_cal</b><br>Serial command: <b>LK F=72</b></html>",
            "<html>校准流程的第 1 步。<br>属性：<b>CRISP State</b><br>属性值：<b>loG_cal</b><br>串口命令：<b>LK F=72</b></html>");
      put("<html>Step 2 in the calibration routine.<br>Property: <b>CRISP State</b><br>Property Value: <b>Dither</b><br>Serial command: <b>LK F=102</b></html>",
            "<html>校准流程的第 2 步。<br>属性：<b>CRISP State</b><br>属性值：<b>Dither</b><br>串口命令：<b>LK F=102</b></html>");
      put("<html>Step 3 in the calibration routine.<br>Property: <b>CRISP State</b><br>Property Value: <b>gain_Cal</b><br>Serial command: <b>LK F=67</b></html>",
            "<html>校准流程的第 3 步。<br>属性：<b>CRISP State</b><br>属性值：<b>gain_Cal</b><br>串口命令：<b>LK F=67</b></html>");
      put("<html>Storage backend for acquisitions.<br>OME-Zarr (OME-NGFF v0.5 / Zarr v3) and OME-BigTIFF are grayscale only; RGB falls back to NDTiff.</html>",
            "<html>采集数据的存储后端。<br>OME-Zarr（OME-NGFF v0.5 / Zarr v3）与 OME-BigTIFF 仅支持灰度；彩色将回退为 NDTiff。</html>");
      put("<html>Sum<br>Property: <b>Sum</b><br>Serial command: <b>LK T?</b></html>",
            "<html>求和<br>属性：<b>Sum</b><br>串口命令：<b>LK T?</b></html>");
      put("<html>The <b>", "<html><b>");
      put("<html>The focus error.<br>Property: <b>Dither Error</b><br>Serial command: <b>LK Y?</b></html>",
            "<html>焦点误差。<br>属性：<b>Dither Error</b><br>串口命令：<b>LK Y?</b></html>");
      put("<html>The signal-to-noise ratio in decibels.<br>Property: <b>Signal Noise Ratio</b><br>Serial command: <b>EXTRA Y?</b></html>",
            "<html>信噪比（分贝）。<br>属性：<b>Signal Noise Ratio</b><br>串口命令：<b>EXTRA Y?</b></html>");
      put("<html>The state of the device.<br>Property: <b>CRISP State</b><br>Serial command: <b>LK X?</b></html>",
            "<html>设备状态。<br>属性：<b>CRISP State</b><br>串口命令：<b>LK X?</b></html>");
      put("<html>This \"processor\" will save images at this point in the pipeline.</html>",
            "<html>此“处理器”会在此管线节点保存图像。</html>");
      put("<html>This plugin requires an <b>ASITiger</b> controller.</html>",
            "<html>此插件需要 <b>ASITiger</b> 控制器。</html>");
      put("<html>Unlock focus.<br>Property: <b>CRISP State</b><br>Property Value: <b>Unlock</b><br>Serial command: <b>UL</b></html>",
            "<html>解除焦点锁定。<br>属性：<b>CRISP State</b><br>属性值：<b>Unlock</b><br>串口命令：<b>UL</b></html>");
      put("<html>Use Z Drive:</html>", "<html>使用 Z 传动：");
      put("<html>When checked, the source channels are passed on to the output datastore<br>in addition to the ratio image.<br><br>Uncheck when processing existing data, to avoid duplicating the source dataset.<br>Note that with this unchecked the ratio window is the only output, and the<br>pipeline's own output datastore will remain empty.</html>",
            "<html>勾选后，除比值图像外，源通道也会被送到输出数据存储。<br><br>处理已有数据时请取消勾选，以免重复生成源数据集。<br>注意：取消勾选后，比值窗口是唯一输出，<br>管线自身的数据存储将保持为空。</html>");
      put("<html>Within distance<br>from surface", "<html>距表面的<br>距离范围");
      put("<html>Z-end (&mu;m)</html>", "<html>Z 终点（&mu;m）</html>");
      put("<html>Z-start (&mu;m)</html>", "<html>Z 起点（&mu;m）</html>");
      put("<html>Z-step (&mu;m):</html>", "<html>Z 步长（&mu;m）：</html>");
      put("?", "？");
      put("AGC:", "AGC：");
      put("ASI Gamepad Beta ", "ASI 手柄 Beta ");
      put("Abort current acquisition and cancel future ones?", "中止当前采集并取消后续采集？");
      put("About", "关于");
      put("About HCS Site Generator ", "关于 HCS 位点生成器 ");
      put("About...", "关于...");
      put("Acquire All Regions", "采集所有区域");
      put("Acquire at current position", "在当前位置采集");
      put("Acquire datasest at multiple postions", "在多个位置采集数据集");
      put("Acquiring dark images...", "正在采集暗场图像...");
      put("Acquiring exposure ", "正在采集曝光 ");
      put("Acquiring region ", "正在采集区域 ");
      put("Acquisition Settings", "采集设置");
      put("Acquisition error occurred", "采集发生错误");
      put("Acquisition finished", "采集完成");
      put("Acquisition mode: ", "采集模式：");
      put("Acquisition(s)", "采集任务");
      put("Activation laser", "激活激光");
      put("Active Camera", "当前相机");
      put("Add Keyframe", "添加关键帧");
      put("Add Point to Current Region", "向当前区域添加点");
      put("Add Reference Point", "添加参考点");
      put("Add a new software settings profile.", "添加新的软件设置配置文件。");
      put("Add to Position List", "添加到位置列表");
      put("Addr ", "地址 ");
      put("Adjusts piezo vs. slice offset from current position", "从当前位置调整压电与切片的偏移");
      put("Advanced timing", "高级时序");
      put("Alert me!", "提醒我！");
      put("Alert text: ", "提醒文本：");
      put("Algorithm to apply on image stack", "应用于图像堆栈的算法");
      put("Align channel:", "对齐通道：");
      put("Align tiles (phase correlation)", "对齐图像块（相位相关）");
      put("Align z-slice:", "对齐 Z 切片：");
      put("Aligning...", "正在对齐...");
      put("Alignment", "对齐");
      put("Alignment mode active", "对齐模式已启用");
      put("Already running fitting analysis", "拟合分析已在进行中");
      put("Always check that the calibration is correct!", "请务必确认校准正确！");
      put("Analysis Macro", "分析宏");
      put("Anchor well:", "锚定孔：");
      put("Anchor:", "锚点：");
      put("Andor Control", "Andor 控制");
      put("Angle (deg):", "角度（度）：");
      put("Animation script:", "动画脚本：");
      put("Annoying Error!", "出错了！");
      put("Append", "追加");
      put("Are you sure you want to remove \"", "确定要移除 \"");
      put("Assemble", "数据组装");
      put("Assign Device to Joystick", "为摇杆分配设备");
      put("Assign actions to buttons", "为按钮分配动作");
      put("AutoLase!", "自动激光！");
      put("Autofocus at current piezo position", "在当前压电位置自动对焦");
      put("Autofocus channel: ", "自动对焦通道：");
      put("Autofocus every ", "自动对焦间隔 ");
      put("Autofocus method to run at each reference point (shared with the main MM window)",
            "每个参考点执行的自动对焦方式（与主窗口共用）");
      put("Autofocus periodically", "周期性自动对焦");
      put("Automated single-molecule density control via laser", "通过激光自动控制单分子密度");
      put("Available disk space: ", "可用磁盘空间：");
      put("Averaging", "平均");
      put("Axis", "轴");
      put("Axis Assignment Table", "轴分配表");
      put("Axis Letter: ", "轴字母：");
      put("Bake the interpolated Z into the positions, add them to the MM position list, and close this window.",
            "把插值得到的 Z 写入各位置，加入 MM 位置列表，并关闭此窗口。");
      put("Base Name:", "基础名称：");
      put("Between surfaces", "表面之间");
      put("Between wells:", "孔之间：");
      put("Bit-depth:", "位深：");
      put("Black = blanked; Gray = no device; Green = centered; Orange = near center; Red = far from center; Pink = making sheet",
            "黑色=已遮挡；灰色=无设备；绿色=居中；橙色=接近中心；红色=远离中心；粉色=正在生成光片");
      put("Blend tiles (feathered overlap)", "混合图像块（羽化重叠区）");
      put("Blending t=", "混合 t=");
      put("Blue Mean:", "蓝色均值：");
      put("Blue scale greater than 20.0, limiting to 20.", "蓝色缩放系数大于 20.0，已限制为 20。");
      put("Blue scale:", "蓝色缩放：");
      put("Bottom Right", "右下");
      put("Box Size (pixels)", "框大小（像素）");
      put("Brightfield", "明场");
      put("Brightness/Contrast", "亮度/对比度");
      put("Browse for a temporary storage directory", "浏览临时存储目录");
      put("Build MM List", "生成 MM 列表");
      put("Build Name: ", "构建名称：");
      put("Button Assignment Table", "按钮分配表");
      put("CFA pattern:", "CFA 模式：");
      put("CPU (Fast)", "CPU（快速）");
      put("CRISP State:", "CRISP 状态：");
      put("Calculate from Image", "从图像计算");
      put("Calculating (exposure ", "正在计算（曝光 ");
      put("Calculating...", "正在计算...");
      put("Calibrate", "校准");
      put("Calibrate XY Stage", "校准 XY 载物台");
      put("Calibrate XY...", "校准 XY...");
      put("Calibration", "校准");
      put("Calibration End Position", "校准结束位置");
      put("Calibration Method", "校准方法");
      put("Calibration Points: 0 (need at least 3)", "校准点：0（至少需要 3 个）");
      put("Calibration Start Position", "校准起始位置");
      put("Camera Offset", "相机偏移");
      put("Camera Offset (counts)", "相机偏移（计数）");
      put("Camera exposure [ms]:", "相机曝光 [毫秒]：");
      put("Camera model:", "相机型号：");
      put("Camera trig duration [ms]:", "相机触发时长 [毫秒]：");
      put("Camera:", "相机：");
      put("Cancel the running automatic Refine Z", "取消正在运行的自动细化 Z");
      put("Cannot determine tile grid positions: ", "无法确定图像块网格位置：");
      put("Capture the current viewer state as the next keyframe", "将当前查看器状态记录为下一个关键帧");
      put("Capturing...", "正在采集...");
      put("Cell ", "单元 ");
      put("Cells Used: ", "已用单元：");
      put("Center LED", "居中 LED");
      put("Ch. 1", "通道 1");
      put("Ch. 2", "通道 2");
      put("Change Settings", "更改设置");
      put("Change channel:", "切换通道：");
      put("Change device to ", "将设备切换为 ");
      put("Change settings on tab activate", "切换选项卡时应用设置");
      put("Channel 1 (I_R):", "通道 1（I_R）：");
      put("Channel 2 (I_L):", "通道 2（I_L）：");
      put("Channel Group (optional): ", "通道组（可选）：");
      put("Channel Group:", "通道组：");
      put("Channel to sharpen", "要锐化的通道");
      put("Channel: ", "通道：");
      put("Channels", "通道");
      put("Check to enable updating the status text.", "勾选后启用状态文本更新。");
      put("Choose Directory", "选择目录");
      put("Choose from open Data Sets", "从已打开的数据集中选择");
      put("Choose the Hand tool for Panning and the other tools for drawing ROIs to create 5D Mosaics.",
            "使用手形工具平移，用其他工具绘制 ROI 以生成 5D 拼接图。");
      put("Cite Micro-Magellan", "引用 Micro-Magellan");
      put("Clear Calibration Points", "清除校准点");
      put("Clear Cells", "清除单元");
      put("Clear ROIs", "清除 ROI");
      put("Clear Regions", "清除区域");
      put("Clear Z", "清除 Z");
      put("Clear all calibration points?", "清除所有校准点？");
      put("Clear all logic cells?", "清除所有逻辑单元？");
      put("Clear the drawn ROI", "清除已绘制的 ROI");
      put("Click and drag to select wells.", "单击并拖动以选择孔。");
      put("Click on a table row", "单击表格中的一行");
      put("Click to move the stage", "单击以移动载物台");
      put("Clock Source:", "时钟源：");
      put("Close this window without adding positions.", "不添加位置直接关闭此窗口。");
      put("Color DPC", "彩色 DPC");
      put("Color Darkfield", "彩色暗场");
      put("Column of the well to use as anchor", "用作锚点的孔所在列");
      put("Columns", "列");
      put("Columns:", "列数：");
      put("Command:", "命令：");
      put("Compile Date: ", "编译日期：");
      put("Computes piezo vs. slice slope and offset from start and end positions", "根据起止位置计算压电与切片的斜率及偏移");
      put("Configuration", "配置");
      put("Configuration manager", "配置管理器");
      put("Configuration manager already running or they are no configurations to manage.", "配置管理器已在运行，或没有可管理的配置。");
      put("Configuration wizard", "配置向导");
      put("Configuration wizard already running.", "配置向导已在运行。");
      put("Configuration:", "配置：");
      put("Configure the slide explorer", "配置切片浏览");
      put("Confirm", "确认");
      put("Confirm Clear", "确认清除");
      put("Confirm Overwrite", "确认覆盖");
      put("Confirm overwrite", "确认覆盖");
      put("Contact ASI for details; advanced features require PLogic card", "详情请联系 ASI；高级功能需要 PLogic 卡");
      put("Continuous live view", "连续实时预览");
      put("Copy directory root from MDA Window", "从多维采集窗口复制根目录");
      put("Copy source channels to output", "将源通道复制到输出");
      put("Correct camera orientation (affine)", "校正相机方向（仿射）");
      put("Correct every ", "校正间隔 ");
      put("Could not move piezo to home", "无法将压电移动到原点");
      put("Could not open browser: ", "无法打开浏览器：");
      put("Could not set White Balance scales as device properties.", "无法把白平衡系数设置为设备属性。");
      put("Create Custom", "自定义创建");
      put("Create Positions", "创建位置");
      put("Creates tiles from ROIs and sends to position list.", "根据 ROI 生成图像块并发送到位置列表。");
      put("Ctrl-click to Move", "按住 Ctrl 单击以移动");
      put("Cuboid", "长方体");
      put("Current", "当前");
      put("Current Grid: ", "当前网格：");
      put("Current Region: 0 images", "当前区域：0 张图像");
      put("Current density", "当前密度");
      put("Current laser power", "当前激光功率");
      put("DPC Bottom", "DPC 下");
      put("DPC Left", "DPC 左");
      put("DPC Processor Settings", "DPC 处理器设置");
      put("DPC Right", "DPC 右");
      put("DPC Top", "DPC 上");
      put("Dark Image (common):", "暗场图像（共用）：");
      put("Darkfield", "暗场");
      put("Data", "数据");
      put("Data kept in ", "数据保存在 ");
      put("Data location", "数据位置");
      put("Data should be on the plot.(", "数据应显示在图上（");
      put("Default", "默认");
      put("Default script loaded.", "已加载默认脚本。");
      put("Delay before camera [ms]:", "相机前置延时 [毫秒]：");
      put("Delay before laser [ms]:", "激光前置延时 [毫秒]：");
      put("Delay before scan [ms]:", "扫描前置延时 [毫秒]：");
      put("Delay before side [ms]:", "侧面前置延时 [毫秒]：");
      put("Delete", "删除");
      put("Delete All", "全部删除");
      put("Delete Reference Point", "删除参考点");
      put("Delete Selected Region", "删除选中区域");
      put("Delete all", "全部删除");
      put("Delete selected", "删除选中");
      put("Delete the configurations of your choice.", "删除您选定的配置。");
      put("Density", "密度");
      put("Density monitor", "密度监视器");
      put("Description not available.", "没有可用的说明。");
      put("Description unavailable", "说明不可用");
      put("Description:", "描述：");
      put("Deskew Open Dataset", "斜切校正已打开的数据集");
      put("Deskew fudge factor:", "斜切校正修正系数：");
      put("Dimension to process", "要处理的维度");
      put("Dimensions", "尺寸");
      put("Directory for temporary explore data (uses system temp dir if empty)", "临时探索数据目录（留空则使用系统临时目录）");
      put("Directory:", "目录：");
      put("Discard all Refine-Z reference points", "丢弃所有细化 Z 参考点");
      put("Display saved images in new window", "在新窗口显示已保存的图像");
      put("Done Saving...", "保存完成...");
      put("Draw an ROI on the image, then add a tiled position list covering it.", "在图像上绘制一个 ROI，然后添加覆盖它的拼接位置列表。");
      put("During SPIM, illumination piezo is moved to home position", "SPIM 过程中照明压电会回到原点位置");
      put("EM Gain", "EM 增益");
      put("Easing:", "缓动：");
      put("Edge?", "边缘？");
      put("Edit Movement Detection Criterion", "编辑运动检测判定条件");
      put("Edit position list...", "编辑位置列表...");
      put("Either position the XY stage at the center of the selected well and press OK.",
            "请先将 XY 载物台移动到所选孔的中心，然后按确定。");
      put("Enable automatic spot detection", "启用自动光斑检测");
      put("End track when missing", "丢失时结束追踪");
      put("Epi side:", "落射侧：");
      put("Error #:", "错误号：");
      put("Error channels to skip : ", "要跳过的错误通道：");
      put("Error interpreting input: ", "解析输入时出错：");
      put("Error: ", "错误：");
      put("Estimated duration: ", "预计耗时：");
      put("Estimated size: ", "预计大小：");
      put("Exceeded number of allowed iterations, adjust your light level and try again", "超过允许的迭代次数，请调整光强后重试");
      put("Exceeded number of allowed iterations, image too bright.", "超过允许的迭代次数，图像过亮。");
      put("Exceeded number of allowed iterations, image too dark.", "超过允许的迭代次数，图像过暗。");
      put("Excitation side:", "激发侧：");
      put("Exclude edge margin (tiles):", "排除边缘余量（图像块）：");
      put("Exclude reference points within this many tiles of the grid edge. Outer tiles often only partially overlap the sample and can fail autofocus. 0 = use all tiles.",
            "排除距网格边缘此数量以内的参考点。外侧图像块往往只与样品部分重叠，自动对焦可能失败。0 表示使用全部图像块。");
      put("Execute", "执行");
      put("Exploration", "探索");
      put("Exploration Area (fields)", "探索区域（视野数）");
      put("Explore", "探索");
      put("Explore a tile first before adding a position", "添加位置前请先探索一个图像块");
      put("Explore!", "开始探索！");
      put("Export Image...", "导出图像...");
      put("Export Images as Displayed...", "按显示效果导出图像...");
      put("Export Normalized", "导出归一化结果");
      put("Export Summary", "导出摘要");
      put("Export all", "全部导出");
      put("Export directory:", "导出目录：");
      put("Export failed: ", "导出失败：");
      put("Export for:", "导出用于：");
      put("Export selected to micro-manager", "将选中项导出到 Micro-Manager");
      put("Export to:", "导出到：");
      put("Exporting...", "正在导出...");
      put("Exposure time", "曝光时间");
      put("Exposure:", "曝光：");
      put("Ext. ID:", "外部 ID：");
      put("External trigger", "外部触发");
      put("FAST_CIRCLES Found", "已找到 FAST_CIRCLES");
      put("FAST_CIRCLES Not Found", "未找到 FAST_CIRCLES");
      put("Failed to parse Miss file", "解析 Miss 文件失败");
      put("Failed to retrieve camera bit depth, using ", "无法获取相机位深，使用 ");
      put("Failed to retrieve color mask pattern, using ", "无法获取彩色掩膜模式，使用 ");
      put("Failed to save ", "保存失败 ");
      put("Failed to turn on color mode.", "无法开启彩色模式。");
      put("Fast Circles Rate: ", "快速圆周速率：");
      put("Fill Array", "填充数组");
      put("Filter 1", "滤光片 1");
      put("Filter 2", "滤光片 2");
      put("Filter 3", "滤光片 3");
      put("Filter 4", "滤光片 4");
      put("Filter 5", "滤光片 5");
      put("Filter 6", "滤光片 6");
      put("Filter Data...", "滤波数据...");
      put("Filter freq, sheet axis [kHz]:", "滤波频率，光片轴 [kHz]：");
      put("Filter freq, slice axis [kHz]:", "滤波频率，切片轴 [kHz]：");
      put("Finalizing...", "正在完成...");
      put("Finalizing... (", "正在完成（");
      put("Find Maxima...", "查找极大值...");
      put("Finding exposure for White Balance algorithm failed.", "为白平衡算法确定曝光失败。");
      put("Fine", "精细");
      put("Finish Current Explore Acquisition", "结束当前探索采集");
      put("Finish acquisitions?", "结束采集？");
      put("Finish existing explore acquisition?", "结束现有的探索采集？");
      put("Firmware:", "固件：");
      put("First Data Set:", "第一个数据集：");
      put("First Logic Cell:", "第一个逻辑单元：");
      put("First side:", "第一侧：");
      put("Fit", "拟合");
      put("Fit Parameters...", "拟合参数...");
      put("Fit using:", "拟合方式：");
      put("Fitter", "拟合器");
      put("Fix Bleach positions based on particle centroid", "根据粒子质心修正漂白位置");
      put("Fix Width", "固定宽度");
      put("Focus Device: ", "对焦设备：");
      put("Focus Movement", "对焦移动");
      put("For more information check https://micro-manager.org/FluidControl",
            "更多信息请见 https://micro-manager.org/FluidControl");
      put("Found less than 4 matching points.  Can not calculate affine transform", "匹配点少于 4 个，无法计算仿射变换");
      put("Frame:", "帧：");
      put("FrameCombiner", "帧合成");
      put("Frames before bleach (used to normalize)", "漂白前帧数（用于归一化）");
      put("Frames per second:", "每秒帧数：");
      put("Free disk space: ", "可用磁盘空间：");
      put("Free-text description of the plate or experiment.", "关于板或实验的自由文本描述。");
      put("From MDA", "来自多维采集");
      put("Full", "完整");
      put("Fullscreen", "全屏");
      put("GPU (Quality)", "GPU（高质量）");
      put("GPU:", "GPU：");
      put("Gain", "增益");
      put("Gamepad Status", "手柄状态");
      put("Generate Script", "生成脚本");
      put("Generate a script block transitioning between the captured keyframes", "生成在已捕获关键帧之间过渡的脚本代码块");
      put("Generate positions covering the drawn ROI using the current pixel size", "按当前像素尺寸生成覆盖所绘 ROI 的位置");
      put("Generate positions only where they fall within the vessel boundary", "仅生成落在容器边界内的位置");
      put("Get Current ROI", "获取当前 ROI");
      put("Get Z position from surface", "从表面获取 Z 位置");
      put("Global Settings", "全局设置");
      put("Go", "执行");
      put("Go To Selected Region", "转到选中区域");
      put("Go home", "回原点");
      put("Go to 0", "归零");
      put("Go to Position", "转到位置");
      put("Go!", "开始！");
      put("Good density from ", "良好密度范围 ");
      put("Gray = no device; Green = centered; Orange = near center; Red = far from center",
            "灰色=无设备；绿色=居中；橙色=接近中心；红色=远离中心");
      put("Green Mean:", "绿色均值：");
      put("Green scale greater than 20.0, limiting to 20.", "绿色缩放系数大于 20.0，已限制为 20。");
      put("Green scale:", "绿色缩放：");
      put("HCS Site Generator ", "HCS 位点生成器 ");
      put("HCS Site Generator\r\n\r\nDerived from HCS plugin by 100X Imaging Inc.\r\nTHIS SOFTWARE IS PROVIDED IN THE HOPE THAT IT MAY BE USEFUL, WITHOUT ANY REPRESENTATIONS OR WARRANTIES, INCLUDING WITHOUT LIMITATION THE WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE. IN NO EVENT SHALL AUTHOR BE LIABLE FOR INDIRECT, EXEMPLARY, PUNITIVE, INCIDENTAL, OR CONSEQUENTIAL DAMAGES ARISING FROM USE OF THIS SOFTWARE, REGARDLESS OF THE FORM OF ACTION, AND WHETHER OR NOT THE AUTHOR HAS BEEN INFORMED OF, OR OTHERWISE MIGHT HAVE ANTICIPATED, THE POSSIBILITY OF SUCH DAMAGES.\r\n\r\n",
            "HCS 位点生成器\r\n\r\n源自 100X Imaging Inc. 的 HCS 插件。\r\n本软件免费提供，希望对您有所帮助，但不提供任何明示或暗示的保证，包括但不限于适销性和特定用途适用性的保证。在任何情况下，作者均不对因使用本软件而产生的间接、示例性、惩罚性、偶然或后果性损害承担责任，不论诉讼形式如何，也不论作者是否已被告知或本应预见到此类损害的可能性。\r\n\r\n");
      put("HCS cal:", "HCS 校准：");
      put("HELP", "帮助");
      put("Hack", "临时方案");
      put("Half", "一半");
      put("Halt!", "停止！");
      put("Hello world!", "你好，世界！");
      put("Hello, world!", "你好，世界！");
      put("Help window", "帮助窗口");
      put("How to handle movement along those axes?", "如何处理沿这些轴的运动？");
      put("I'm an example plugin!", "我是一个示例插件！");
      put("I/O:", "I/O：");
      put("Illum. piezo:", "照明压电：");
      put("Illuminate LED Array Controller", "Illuminate LED 阵列控制器");
      put("Image Flipper", "图像翻转");
      put("Image threshold", "图像阈值");
      put("Image too bright, please, decrease light levels and try again.", "图像过亮，请降低光强后重试。");
      put("Image too dark, please, increase light levels and try again.", "图像过暗，请提高光强后重试。");
      put("Image tools", "图像工具");
      put("Imaging", "成像");
      put("Imaging Path A", "成像光路 A");
      put("Imaging Path B", "成像光路 B");
      put("Imaging ROI (pixels)", "成像 ROI（像素）");
      put("Imaging center: ", "成像中心：");
      put("Imaging parameters...", "成像参数...");
      put("Imaging piezo:", "成像压电：");
      put("Imposed", "强制");
      put("In Explore mode, the slide map will be acquired as you zoom and pan.", "在探索模式下，缩放和平移时会实时采集切片地图。");
      put("In Memory", "内存中");
      put("In Navigate mode, you can move the stage by double-clicking on the slide map.", "在导航模式下，双击切片地图即可移动载物台。");
      put("In progress...", "进行中...");
      put("In well:", "孔内：");
      put("Inactive...", "未激活...");
      put("Include Average Channel", "包含平均通道");
      put("Include channel colors", "包含通道颜色");
      put("Inexplicably failed to invert the affine transform", "无法求逆仿射变换（原因不明）");
      put("Input", "输入");
      put("Input Data Set:", "输入数据集：");
      put("Input Gain:", "输入增益：");
      put("Interactively build a script by capturing viewer keyframes", "通过捕获查看器关键帧交互式生成脚本");
      put("Intercept:", "截距：");
      put("Interpolation", "插值");
      put("Interrupt tile acquisition after the current tile finishes.", "当前图像块完成后中断采集。");
      put("Interrupted.", "已中断。");
      put("Interval", "间隔");
      put("Interval (um):", "间隔（微米）：");
      put("Interval [ms]", "间隔 [毫秒]");
      put("Interval [s]:", "间隔 [秒]：");
      put("Invert?", "反相？");
      put("It automatically loads all 'PressurePump' and 'Volumetric pump' devices.You can select which devices",
            "会自动加载所有 'PressurePump' 和 'Volumetric pump' 设备。您可以选择哪些设备");
      put("Keep Original Images", "保留原始图像");
      put("Keep the original images in the output dataset", "在输出数据集中保留原始图像");
      put("Keyframe ", "关键帧 ");
      put("LED Intensity [%]", "LED 强度 [%]");
      put("LOAD", "载入");
      put("Laser", "激光");
      put("Laser = Default", "激光 = 默认");
      put("Laser Options", "激光选项");
      put("Laser max (V)", "激光最大值（伏）");
      put("Laser min (V)", "激光最小值（伏）");
      put("Laser start (V)", "激光起始值（伏）");
      put("Laser trig duration [ms]:", "激光触发时长 [毫秒]：");
      put("Left-Right Split", "左右分割");
      put("Light Profile", "光强分布");
      put("Light Profile Graph:", "光强分布图：");
      put("Light Sheet Control", "光片控制");
      put("Light level seems to be too low, adjust your light level and try again", "光强似乎过低，请调整后重试");
      put("Line scan duration [ms]:", "行扫描时长 [毫秒]：");
      put("Linear (EM) Gain", "线性（EM）增益");
      put("Lines scans per slice:", "每切片行扫描数：");
      put("Live density profile", "实时密度曲线");
      put("Live scan period [ms]:", "实时扫描周期 [毫秒]：");
      put("Load", "载入");
      put("Load Reference Image", "载入参考图像");
      put("Load Regions From Folder", "从文件夹载入区域");
      put("Load Sample", "载入示例");
      put("Load Settings", "载入设置");
      put("Load failed: ", "载入失败：");
      put("Load from File", "从文件载入");
      put("Load script from a file", "从文件载入脚本");
      put("Load settings from a JSON files and send serial commands to the controller.", "从 JSON 文件载入设置并向控制器发送串口命令。");
      put("Loaded: ", "已载入：");
      put("Lock Range [mm]", "锁定范围 [毫米]");
      put("Locked", "已锁定");
      put("Loop Gain", "环路增益");
      put("Lower value:", "下限值：");
      put("MTrack", "MTrack");
      put("Made with \u2764 by ASI", "由 ASI 用 \u2764 制作");
      put("Main", "主");
      put("Make all exposures equal to the top channel exposures", "让所有曝光与顶层通道的曝光相同");
      put("Make sure Vmin, Vmax, Vstart and min step are numbers", "请确保 Vmin、Vmax、Vstart 与最小步长都是数字");
      put("Manual mode: Ctrl-click a tile, focus, then click Set Z to record it.",
            "手动模式：按住 Ctrl 单击图像块，对焦后点击「设置 Z」记录。");
      put("Mark Point", "标记点");
      put("Max Iterations", "最大迭代次数");
      put("Max displacement (px):", "最大位移（像素）：");
      put("Max distance (pixels)", "最大距离（像素）");
      put("Max distance:", "最大距离：");
      put("Max offset change:", "最大偏移变化：");
      put("Mean target:", "目标均值：");
      put("Mean:", "均值：");
      put("Measured", "实测");
      put("Memory", "内存");
      put("Menu", "菜单");
      put("Method:", "方法：");
      put("Micro-Magellan ", "Micro-Magellan ");
      put("Micro-Magellan User Guide", "Micro-Magellan 用户指南");
      put("Microns Per Volt:", "微米/伏：");
      put("Min movement:", "最小移动：");
      put("Min. step (V)", "最小步长（伏）");
      put("Mirror", "镜像");
      put("Mirror the projected image horizontally (left-right).", "水平（左右）镜像投影图像。");
      put("Mist file: ", "Mist 文件：");
      put("Mode", "模式");
      put("Mode:", "模式：");
      put("Modifying the name of the configuration will create a new configuration (use the configuration manager to delete configurations).",
            "修改配置名称会创建新配置（删除配置请使用配置管理器）。");
      put("Monitor", "监视器");
      put("Monitor interval (ms)", "监视间隔（毫秒）");
      put("Motion correction", "运动校正");
      put("Move", "移动");
      put("Move SPIM head height to match lower Z position", "调整 SPIM 头高度以匹配较低的 Z 位置");
      put("Move SPIM head to set height after sample loading", "样品装载后移动 SPIM 头设置高度");
      put("Move SPIM head to set height for sample loading", "移动到装载样品所需的高度");
      put("Move lower Z position to match SPIM head height", "调整较低 Z 位置以匹配 SPIM 头高度");
      put("Move slice and piezo down together", "切片与压电一起下移");
      put("Move slice and piezo up together", "切片与压电一起上移");
      put("Moves middle of visible part to the center", "将可见部分的中心移到画面中央");
      put("Moves piezo to specified center and also slice", "把压电移动到指定中心，并同步移动切片");
      put("N/A", "不适用");
      put("NA:", "数值孔径：");
      put("NDTiff File", "NDTiff 文件");
      put("NOT WORKING YET!", "尚未生效！");
      put("Name:", "名称：");
      put("Navigate", "导航");
      put("Navigation offsets (parcentricity & parfocality):", "导航偏移（同心性与齐焦性）：");
      put("Need at least 2 frames to calculate expected mean and standard deviation.", "至少需要 2 帧才能计算期望均值与标准差。");
      put("Need to configure pixel size in Micro-Manager to use light sheet mode.",
            "使用光片模式前需在 Micro-Manager 中配置像素尺寸。");
      put("New Grid", "新建网格");
      put("New Surface", "新建表面");
      put("No Pixel Size Calibration available.\nWould you like create one?", "没有可用的像素尺寸校准。\n是否现在创建？");
      put("No PressurePumps found", "未找到 PressurePump 设备");
      put("No Volumetric pumps found.", "未找到 Volumetric 泵。");
      put("No description available", "没有可用的说明");
      put("Noise tolerance", "噪声容限");
      put("Not a value", "不是有效数值");
      put("Not found", "未找到");
      put("Not started yet...", "尚未开始...");
      put("Note: plugin must be restarted for some changes to take full effect.", "注意：部分改动需重启插件后才能完全生效。");
      put("Nr of frames used to fix bleach-particle offset", "用于修正漂白-粒子偏移的帧数");
      put("Nr. of Frames after", "之后帧数");
      put("Number", "序号");
      put("Number of Cells: ", "单元数量：");
      put("Number of Devices: ", "设备数量：");
      put("Number of Pulses:", "脉冲数：");
      put("Number of Splits:", "分割数：");
      put("Number of autofocus reference points", "自动对焦参考点数量");
      put("Number of images to process", "要处理的图像数");
      put("Number of images:", "图像数量：");
      put("Number of sides:", "侧面数量：");
      put("Number:", "编号：");
      put("Objective NA", "物镜数值孔径");
      put("Offset X (px):", "X 偏移（像素）：");
      put("Offset Y (px):", "Y 偏移（像素）：");
      put("Offset:", "偏移：");
      put("On Disk", "磁盘上");
      put("On tab activate:", "切换选项卡时：");
      put("Only use with Pixel Size Calibration:", "仅在存在像素尺寸校准时使用：");
      put("Only within vessel", "仅在容器内");
      put("Open 3D animation script editor", "打开三维动画脚本编辑器");
      put("Open Browser", "打开浏览器");
      put("Open Existing", "打开已有");
      put("Open a previously saved Deskew Explore dataset.", "打开之前保存的斜切校正探索数据集。");
      put("Open a previously saved Explorer dataset.", "打开之前保存的 Explorer 数据集。");
      put("Open dataset", "打开数据集");
      put("Open magnified view of a single well", "打开单个孔的放大视图");
      put("Open the Refine Z window to measure focus at reference points and interpolate it across the generated positions.",
            "打开「细化 Z」窗口，在参考点测量焦点并插值到生成的位置。");
      put("Open the default browser and navigate to the Tiger Programmable Logic Card Manual?",
            "是否用默认浏览器打开 Tiger 可编程逻辑卡手册？");
      put("Open the default browser and navigate to the online manual.", "用默认浏览器打开在线手册。");
      put("Or mark the top, right, bottom, and left edge of the selected well and press OK",
            "或依次标记所选孔的上、右、下、左边缘后按确定");
      put("Order:", "顺序：");
      put("Orthogonal Views - ", "正交视图 - ");
      put("Output Logic Cell: ", "输出逻辑单元：");
      put("Output Save format: ", "输出保存格式：");
      put("Output file (.mp4):", "输出文件（.mp4）：");
      put("Output file already exists: ", "输出文件已存在：");
      put("Output is 32-bit float, in a separate window.", "输出为 32 位浮点，显示在单独窗口中。");
      put("Overlap (%):", "重叠（%）：");
      put("Overlap [\u00b5m]", "重叠 [\u00b5m]");
      put("OverlapMode", "重叠模式");
      put("Overwrite", "覆盖");
      put("Overwrite exisitng file?", "是否覆盖已有文件？");
      put("PLogic Device", "PLogic 设备");
      put("PLogic Device:", "PLogic 设备：");
      put("PLogic Mode: ", "PLogic 模式：");
      put("PM/QI Automatic White Balance utility", "PM/QI 自动白平衡工具");
      put("PTC Tools", "PTC 工具");
      put("PTCTools", "PTCTools");
      put("Panels", "面板");
      put("Parameters", "参数");
      put("Parse error: ", "解析错误：");
      put("Path A:", "光路 A：");
      put("Path B:", "光路 B：");
      put("Percentage of overlap between adjacent tiles for better stitching.", "相邻图像块的重叠百分比，用于改善拼接。");
      put("Percentage overlap between adjacent tiles (0-50%).", "相邻图像块的重叠百分比（0-50%）。");
      put("Perform a time-lapse acquisition", "执行延时采集");
      put("Photon Conversion factor", "光子转换系数");
      put("Photon Transfer Curve Tools version: ", "光子转移曲线工具版本：");
      put("Pick property to control", "选择要控制的属性");
      put("Piezo A", "压电 A");
      put("Piezo B", "压电 B");
      put("Piezo increment used by up/down arrow buttons", "上下箭头按钮使用的压电增量");
      put("Pixel Size is 0. Must set pixel size.", "像素尺寸为 0，必须先设置像素尺寸。");
      put("Pixel size [um]", "像素尺寸 [微米]");
      put("PixelSize (nm)", "像素尺寸（纳米）");
      put("Plate Info...", "板信息...");
      put("Please contact ASI if you would like to update.", "如需升级请联系 ASI。");
      put("Please enter a valid number.", "请输入有效数字。");
      put("Please setup ROI(s).", "请先设置 ROI。");
      put("Please specify an output .mp4 file.", "请指定输出的 .mp4 文件。");
      put("Plot", "绘图");
      put("Plot Profile", "绘制剖面");
      put("Plugin", "插件");
      put("Plugin Settings", "插件设置");
      put("Plugin offset set at position: ", "插件偏移已设置于位置：");
      put("Poll this device", "轮询此设备");
      put("Polling Interval: ", "轮询间隔：");
      put("Polling Rate [ms]", "轮询速率 [毫秒]");
      put("Position refresh interval (s):", "位置刷新间隔（秒）：");
      put("Position the field of view to a white or grey area.  After the WB scales", "将视野对准白色或灰色区域。待白平衡系数");
      put("Positions...", "位置...");
      put("Post-move delay [ms]:", "移动后延时 [毫秒]：");
      put("Power", "功率");
      put("Power (mW):", "功率（毫瓦）：");
      put("Pre-Filter", "前置滤波");
      put("Pre-bleach", "漂白前");
      put("Preparing...", "正在准备...");
      put("Press OK when ready", "准备好后按确定");
      put("Problem with acquisition settings: \n", "采集设置有问题：\n");
      put("Process", "处理");
      put("Processed ", "已处理 ");
      put("Processing", "处理中");
      put("Properties", "属性");
      put("Property name", "属性名称");
      put("Provide location of text file containing Point and Shoot  timestamps and locations",
            "提供包含点击采集时间戳与位置的文本文件路径");
      put("Pulse Delay:", "脉冲延时：");
      put("Pulse Duration:", "脉冲宽度：");
      put("ROI Manager", "ROI 管理器");
      put("ROI->Pos", "ROI→位置");
      put("Radius of bleach spot (pixels)", "漂白光斑半径（像素）");
      put("Range (um):", "范围（微米）：");
      put("Range Slider Demo", "范围滑块示例");
      put("Range [pixels]", "范围 [像素]");
      put("Ratio Imaging", "比值成像");
      put("Read Noise (e)", "读出噪声（e）");
      put("Ready", "就绪");
      put("Real Time", "实时");
      put("Real Time Graph:", "实时曲线：");
      put("Record", "录制");
      put("Record 3D viewer", "录制三维查看器");
      put("Red Mean:", "红色均值：");
      put("Red scale greater than 20.0, limiting to 20.", "红色缩放系数大于 20.0，已限制为 20。");
      put("Red scale:", "红色缩放：");
      put("Reference Lines", "参考线");
      put("Reference Points (", "参考点（");
      put("Refine Z", "细化 Z");
      put("Refine Z map", "细化 Z 图");
      put("Refresh the Logic Cells and Physical I/O tabs:", "刷新「逻辑单元」与「物理 I/O」选项卡：");
      put("Regions to Acquire", "要采集的区域");
      put("Relative acceleration time:", "相对加速时间：");
      put("Remove Selected", "移除选中");
      put("Remove the last software settings profile.", "移除最后一个软件设置配置文件。");
      put("Remove the selected keyframe from the reel", "从序列中移除选中的关键帧");
      put("Replace the script with the built-in example", "用内置示例替换当前脚本");
      put("Report a bug", "报告问题");
      put("Reset Plot", "重置绘图");
      put("Resets rotation, and centers the complete volume", "重置旋转并将整个体数据居中");
      put("Residuals:", "残差：");
      put("Resolution [pixels]", "分辨率 [像素]");
      put("Restore viewer state after animation", "动画结束后恢复查看器状态");
      put("Results", "结果");
      put("Root:", "根目录：");
      put("Rotate", "旋转");
      put("Rotate the projected image by the selected angle.", "按所选角度旋转投影图像。");
      put("Rotates the object back onto the xyz axes", "把对象旋转回 xyz 坐标轴");
      put("Row of the well to use as anchor", "用作锚点的孔所在行");
      put("Rows", "行");
      put("Rows:", "行数：");
      put("Run Acquisition", "运行采集");
      put("Run Autofocus", "运行自动对焦");
      put("Run WB", "运行白平衡");
      put("Run acquisition(s)", "运行采集");
      put("Run the focus curve routine and view a plot of the focus curve data.", "运行焦点曲线流程并查看焦点曲线数据图。");
      put("SAVE", "保存");
      put("SNR [dB]:", "信噪比 [dB]：");
      put("Sample exposure [ms]:", "样品曝光 [毫秒]：");
      put("Save Data", "保存数据");
      put("Save Region for Acquisition", "保存采集区域");
      put("Save Settings", "保存设置");
      put("Save as:", "另存为：");
      put("Save failed: ", "保存失败：");
      put("Save format: ", "保存格式：");
      put("Save or load settings file:", "保存或载入设置文件：");
      put("Save path: ", "保存路径：");
      put("Save script to a file", "将脚本保存到文件");
      put("Save settings to the controller?", "是否把设置保存到控制器？");
      put("Save the Physical I/O and Logic Cells of the selected PLogic device to JSON.",
            "将所选 PLogic 设备的物理 I/O 与逻辑单元保存为 JSON。");
      put("Save to File", "保存到文件");
      put("Save to file", "保存到文件");
      put("Saved to: ", "已保存到：");
      put("Saves calibration end position for imaging piezo and scanner slice (should be focused)",
            "保存成像压电与扫描切片的校准结束位置（应处于合焦状态）");
      put("Saves calibration start position for imaging piezo and scanner slice (should be focused)",
            "保存成像压电与扫描切片的校准起始位置（应处于合焦状态）");
      put("Saving directory: ", "保存目录：");
      put("Saving name: ", "保存名称：");
      put("Saving...", "正在保存...");
      put("Scan A", "扫描 A");
      put("Scan B", "扫描 B");
      put("Scan Parameters", "扫描参数");
      put("Scan overshoot distance [\u00B5m]:", "扫描过冲距离 [\u00B5m]：");
      put("Scan reset time [ms]:", "扫描复位时间 [毫秒]：");
      put("Scan settle time [ms]:", "扫描稳定时间 [毫秒]：");
      put("Scan...", "扫描...");
      put("Scoring algorithm:", "评分算法：");
      put("Script Assistant...", "脚本助手...");
      put("Script contains no instructions.", "脚本中没有任何指令。");
      put("Script inserted from Script Assistant.", "已从脚本助手插入脚本。");
      put("Script...", "脚本...");
      put("Second Data Set:", "第二个数据集：");
      put("See http://dispim.org for further information.", "更多信息请见 http://dispim.org。");
      put("Select a configuration", "选择一个配置");
      put("Select a configuration to delete.", "选择要删除的配置。");
      put("Select a configuration:", "选择配置：");
      put("Select a plugin", "选择插件");
      put("Select a plugin:", "选择插件：");
      put("Select all", "全选");
      put("Select or deselect all channels", "全选或取消全选所有通道");
      put("Select sharpest for each channel", "为每个通道选择最清晰的一帧");
      put("Select the software settings profile.", "选择软件设置配置文件。");
      put("Select the type of vessel on the stage", "选择载物台上的容器类型");
      put("Send", "发送");
      put("Send serial commands to the controller to update the Logic Cells and Physical I/O tabs.",
            "向控制器发送串口命令以刷新「逻辑单元」与「物理 I/O」选项卡。");
      put("Send the PLogic card the program to change the camera trigger rate.", "向 PLogic 卡发送修改相机触发频率的程序。");
      put("Send the SAVESET Z command to the scanner device.", "向扫描器设备发送 SAVESET Z 命令。");
      put("Sequence data:", "序列数据：");
      put("Set 0", "置零");
      put("Set 3-Point List", "设置三点列表");
      put("Set A1 Center", "设 A1 为中心");
      put("Set Anchor", "设置锚点");
      put("Set Z", "设置 Z");
      put("Set current Z", "设置当前 Z");
      put("Set current stage position as the ", "将当前载物台位置设为 ");
      put("Set current stage position as the center of the selected well", "将当前载物台位置设为所选孔的中心");
      put("Set home", "设为原点");
      put("Set index: ", "设置序号：");
      put("Set overlap percentage (0-50%). Higher values improve stitching but increase acquisition time.",
            "设置重叠百分比（0-50%）。数值越大拼接效果越好，但采集时间更长。");
      put("Set the plate name, description, external identifier (barcode/LIMS ID), and status — embedded in the OME metadata of acquired images.",
            "设置板名称、描述、外部标识（条码/LIMS ID）与状态 —— 将写入采集图像的 OME 元数据。");
      put("Sets piezo center position for acquisition", "设置采集时使用的压电中心位置");
      put("Settings", "设置");
      put("Settings:", "设置：");
      put("Shape to draw for the position region", "位置区域使用的绘制形状");
      put("Sharpness algorithm", "清晰度算法");
      put("Sheet angle dy/dz (_\\) in degrees:", "光片角度 dy/dz (_\\)（度）：");
      put("Sheet offset:", "光片偏移：");
      put("Sheet width:", "光片宽度：");
      put("Shift the plate layout so A1 is centered at the current stage position (session only).",
            "移动板布局，使 A1 居中于当前载物台位置（仅本次会话）。");
      put("Should be the first two axes on the MicroMirror card, usually AB", "应为 MicroMirror 卡上的前两个轴，通常是 AB");
      put("Show Bleach", "显示漂白");
      put("Show Controls", "显示控件");
      put("Show Z map", "显示 Z 图");
      put("Show a window with the positions colour coded by the Z they will receive", "打开一个窗口，按各位置将获得的 Z 值着色显示");
      put("Show density map", "显示密度图");
      put("Show density profile", "显示密度曲线");
      put("Show fit", "显示拟合");
      put("Show graph", "显示图表");
      put("Show masks", "显示掩膜");
      put("Show:", "显示：");
      put("Shutter width [\u00B5m]:", "快门宽度 [\u00B5m]：");
      put("Similar to pressing \"HOME\" button on joystick case, but only for this axis",
            "类似于握手柄上的 \"HOME\" 键，但仅作用于本轴");
      put("Similar to pressing \"ZERO\" button on joystick, but only for this axis", "类似于握手柄上的 \"ZERO\" 键，但仅作用于本轴");
      put("Skip Channels...", "跳过通道...");
      put("Skip channel(s):", "跳过的通道：");
      put("Slice period [ms]:", "切片周期 [毫秒]：");
      put("Slice position:", "切片位置：");
      put("Slice step size [\u00B5m]:", "切片步长 [\u00B5m]：");
      put("Slice:", "切片：");
      put("Slices per side:", "每侧切片数：");
      put("Slope / offset:", "斜率/偏移：");
      put("Slope and Offset Calibration", "斜率与偏移校准");
      put("Slope:", "斜率：");
      put("Smoothing (frames)", "平滑（帧数）");
      put("Snap 3D", "三维快照");
      put("Snap Image", "拍摄图像");
      put("Snap an image at the current location", "在当前位置拍摄图像");
      put("Snap new image", "拍摄新图像");
      put("Snap-on-Move", "移动即拍摄");
      put("Snap-on-Move: ", "移动即拍摄：");
      put("Snapshot of 3D viewer", "三维查看器快照");
      put("Something happened!", "出问题了！");
      put("Source Address:", "源地址：");
      put("Space", "空格");
      put("Spacing (px):", "间距（像素）：");
      put("Spacing Rule:", "间距规则：");
      put("Spacing X,Y [\u00b5m]", "X、Y 间距 [\u00B5m]");
      put("Spacing [\u00b5m]", "间距 [\u00B5m]");
      put("Speed", "速度");
      put("Speed / Slope:", "速度/斜率：");
      put("Split Channels", "拆分通道");
      put("SplitView", "分屏视图");
      put("Spot Detection", "光斑检测");
      put("Stage Position: --", "载物台位置：--");
      put("Stage Position: Error reading position", "载物台位置：读取位置出错");
      put("Stage Position: No XY stage configured", "载物台位置：未配置 XY 载物台");
      put("Stage scanning not supported by your firmware.", "您的固件不支持载物台扫描。");
      put("Start Delay:", "起始延时：");
      put("Start Hunting", "开始搜寻");
      put("Start explore mode with tiled NDViewer. Click tiles to acquire deskewed projections.",
            "以拼接 NDViewer 启动探索模式。点击图像块可采集斜切校正后的投影。");
      put("Start explore mode. Right-click to select tiles, left-click to acquire.", "启动探索模式。右键选择图像块，左键采集。");
      put("Start log file", "开始记录日志");
      put("Start the configuration wizard, allowing configurating the UI or creating a new configuration.",
            "启动配置向导，可配置界面或创建新配置。");
      put("Status:", "状态：");
      put("Status: Calibrated - Ctrl+click to navigate, Shift+click to remove a calibration point",
            "状态：已校准 - Ctrl+单击可导航，Shift+单击可删除校准点");
      put("Status: Calibrating - Move stage to a feature, then Ctrl+click the corresponding point in the image",
            "状态：校准中 - 将载物台移到某个特征处，然后 Ctrl+单击图像中对应的点");
      put("Status: No image loaded", "状态：未加载图像");
      put("Step size [\u00B5m]:", "步长 [\u00B5m]：");
      put("Step size: ", "步长：");
      put("Stitch cancelled. A partial dataset was saved to:\n", "拼接已取消。部分数据集已保存到：\n");
      put("Stitch data based on Mist plugin locations", "基于 Mist 插件位置拼接数据");
      put("Stitching t=", "拼接 t=");
      put("Stop Drawing", "停止绘制");
      put("Stop Recording", "停止录制");
      put("Stop logging", "停止记录日志");
      put("Stop tile acquisition after the current tile finishes.", "当前图像块完成后停止采集。");
      put("Stopping...", "正在停止...");
      put("Stopping…", "正在停止…");
      put("Storage:", "存储：");
      put("Straighten", "拉直");
      put("Sum:", "求和：");
      put("Surface: ", "表面：");
      put("Surfaces and Grids", "表面与网格");
      put("Surveyor Configuration", "Surveyor 配置");
      put("Switch configuration", "切换配置");
      put("Switch plugin", "切换插件");
      put("Sync", "同步");
      put("Sync exposures", "同步曝光");
      put("Temp", "临时");
      put("Test", "测试");
      put("The controller is currently updating.\nPlease wait for updates to finish.\nStop updates?",
            "控制器正在更新。\n请等待更新完成。\n是否停止更新？");
      put("The current configuration cannot be deleted.", "当前配置无法删除。");
      put("The rate in milliseconds that the device is polled to update the status text.", "轮询设备以更新状态文本的间隔（毫秒）。");
      put("The software settings profiles are saved in the plugin settings.", "软件设置配置文件保存在插件设置中。");
      put("There was an error loading the file", "载入文件时出错");
      put("This feature requires firmware version 3.50 or greater.", "此功能需要 3.50 或更高版本的固件。");
      put("This plugin is a work in progress; please contact the authors with bug reports or feature requests (<a href='mailto:jon@asiimaging.com'>jon@asiimaging.com</a>, <a href='mailto:info@micro-manager.org'>info@micro-manager.org</a>).<p>If you encounter bugs, the first step is to check and see if your problem has already been fixed by using a recent nightly build of Micro-Manager. If not, it is helpful to generate a problem report using \"Help\"-> \"Report Problem...\" in the main Micro-Manager window.  After clicking \"Done\" you can submit it the usual way and it eventually will get to the plugin developers or you can click \"View Report\", save the text as a file, and then email that file directly to the plugin developers (Jon and Nico).<p>Further information and instructions are on the Micro-Manager wiki (<a href='http://micro-manager.org/wiki/ASIdiSPIM_Plugin'>http://micro-manager.org/wiki/ASIdiSPIM_Plugin</a>) as well as in the diSPIM User Manual (<a href='http://www.asiimaging.com/downloads/manuals/diSPIM_Manual.pdf'>http://www.asiimaging.com/downloads/manuals/diSPIM_Manual.pdf</a>).",
            "本插件仍在开发中；如有缺陷或功能需求，请联系作者（<a href='mailto:jon@asiimaging.com'>jon@asiimaging.com</a>、<a href='mailto:info@micro-manager.org'>info@micro-manager.org</a>）。<p>如果遇到缺陷，请先用最新的 Micro-Manager 每夜构建确认问题是否已修复。若仍未解决，建议在 Micro-Manager 主窗口中通过 \"帮助\"→\"报告问题...\" 生成问题报告。点击 \"完成\" 后可按常规方式提交，报告最终会到达插件开发者；也可以点击 \"查看报告\"，把文本保存为文件后直接邮件发给开发者（Jon 和 Nico）。<p>更多信息与说明见 Micro-Manager 维基（<a href='http://micro-manager.org/wiki/ASIdiSPIM_Plugin'>http://micro-manager.org/wiki/ASIdiSPIM_Plugin</a>）以及 diSPIM 用户手册（<a href='http://www.asiimaging.com/downloads/manuals/diSPIM_Manual.pdf'>http://www.asiimaging.com/downloads/manuals/diSPIM_Manual.pdf</a>）。");
      put("This plugin is built by Lars Kool, Institut Pierre-Gilles de Gennes, Paris.",
            "本插件由巴黎 Institut Pierre-Gilles de Gennes 的 Lars Kool 开发。");
      put("This plugin requires a Tiger controller with a PLogic card.", "此插件需要带 PLogic 卡的 Tiger 控制器。");
      put("This plugin requires an ASI CRISP Autofocus device.", "此插件需要 ASI CRISP 自动对焦设备。");
      put("This plugin supports 16-bit pixels only.\nCurrent bit depth is ", "此插件仅支持 16 位像素。\n当前位深为 ");
      put("This will overwrite the current settings for ", "这将覆盖以下对象的当前设置：");
      put("Threads:", "线程数：");
      put("Threshold must be between ", "阈值必须介于 ");
      put("Threshold:", "阈值：");
      put("Threshold: ", "阈值：");
      put("Tiger Controller Found", "已找到 Tiger 控制器");
      put("Tiger Controller Not Found", "未找到 Tiger 控制器");
      put("Tile overlap (%):", "图像块重叠（%）：");
      put("Time", "时间");
      put("Time Interval (ms)", "时间间隔（毫秒）");
      put("Tmp Path:", "临时路径：");
      put("To acquire mosaics, you must use multiple positions.\n\nTo use the standard Multi-Dimensional Acquisition, click the Multi-D Acq. button\non the main Micro-Manager window.",
            "要采集拼接图，必须使用多个位置。\n\n如需使用标准多维采集，请点击主窗口上的「多维采集」按钮。");
      put("Toggle Box", "显示/隐藏框");
      put("Toggle visibility of the wireFrame Box", "切换线框盒的显示");
      put("Top Left", "左上");
      put("Top-Bottom Split", "上下分割");
      put("Total:", "合计：");
      put("Track", "追踪");
      put("Track!", "开始追踪！");
      put("Transform:", "变换：");
      put("Trigger", "触发");
      put("Trigger Address:", "触发地址：");
      put("Trigger Source:", "触发源：");
      put("Turn on fullscreen mode.", "进入全屏模式。");
      put("Turn on or off Light Profile Graph", "显示/隐藏光强分布图");
      put("Turn on or off the Real Time Graph", "显示/隐藏实时曲线");
      put("Unlocked", "未锁定");
      put("Unsupported bit depth index: ", "不支持的位深索引：");
      put("Unsupported camera bit depth: ", "不支持的相机位深：");
      put("Unsupported color mask pattern ", "不支持的彩色掩膜模式 ");
      put("Unsupported color mask pattern index: ", "不支持的彩色掩膜模式索引：");
      put("Update", "更新");
      put("Update Interval:", "更新间隔：");
      put("Update Rate [ms]", "更新速率 [毫秒]");
      put("Update Reference Point", "更新参考点");
      put("Updates all UIProperties to the current value.", "将所有 UI 属性更新为当前值。");
      put("Upper value:", "上限值：");
      put("Use", "使用");
      put("Use 3-Point Z-Plane", "使用三点 Z 平面");
      put("Use Camera", "使用相机");
      put("Use GPU", "使用 GPU");
      put("Use Navigation joystick settings", "使用导航摇杆设置");
      put("Use TIFF...", "使用 TIFF...");
      put("Use current Z position", "使用当前 Z 位置");
      put("Use live mode and a Pattern Overlay to position  edges in the center of the image.",
            "使用实时模式与图案叠加层，把边缘定位到图像中心。");
      put("Use the Z-stack and channel settings from the MDA window.", "使用多维采集窗口中的 Z 堆栈与通道设置。");
      put("Use these!", "使用这些！");
      put("Use time points", "使用时间点");
      put("Use whole stack", "使用整个堆栈");
      put("Value", "值");
      put("Version: ", "版本：");
      put("Vessel:", "容器：");
      put("View a plot of focus curve data loaded from a .csv file.", "查看从 .csv 文件载入的焦点曲线数据图。");
      put("Viewer not ready - cannot capture.", "查看器未就绪，无法捕获。");
      put("Volume:", "体积：");
      put("Wait After Lock:", "锁定后等待：");
      put("Waiting for images...", "正在等待图像...");
      put("Waiting for user to enter regions...", "正在等待用户输入区域...");
      put("Warning comes here", "警告信息显示在这里");
      put("Warning: frame numbers not strictly increasing - script may be incorrect.", "警告：帧号未严格递增 —— 脚本可能有误。");
      put("Warning: the Slide Explorer plugin can move the XY-stage\nlong distances. Please be careful not to pan far from the\nslide and make sure the objectives don't hit any other\nhardware. Use at your own risk!",
            "警告：切片浏览插件可能会让 XY 载物台\n长距离移动。请注意不要偏离切片太远，\n并确保物镜不会撞到其他硬件。\n使用风险自负！");
      put("Waveforms", "波形");
      put("Well Zoom", "孔放大");
      put("When unselected, pgFocus will automatically adjust the exposure time", "取消勾选时，pgFocus 会自动调整曝光时间");
      put("Which axes should be set at each position?", "每个位置应设置哪些轴？");
      put("White Balance Failure", "白平衡失败");
      put("Window (px):", "窗口（像素）：");
      put("Workflow status annotation (e.g. \"transfection done; imaging todo\").", "工作流状态备注（例如 \"转染完成；待成像\"）。");
      put("Writing t=", "写入 t=");
      put("Wrong calibrations can result in damaged equipment! ", "错误的校准可能损坏设备！");
      put("X Offset (pixels)", "X 偏移（像素）");
      put("X axis:", "X 轴：");
      put("X offset:", "X 偏移：");
      put("XY Footprint postions", "XY 覆盖位置");
      put("XY Stage Device: ", "XY 载物台设备：");
      put("XY Stage Limits:", "XY 载物台限位：");
      put("XY Stage Movement", "XY 载物台移动");
      put("XY Stage and Camera are not calibrated to each other. \nOpen \"Devices--Pixel size calibration\" and set up Affine transform",
            "XY 载物台与相机之间尚未校准。\n请打开「设备--像素尺寸校准」并设置仿射变换");
      put("XY Stage set at position: ", "XY 载物台已设置于位置：");
      put("XY stage positions from:", "XY 载物台位置来自：");
      put("XY tile overlap:", "XY 图像块重叠：");
      put("Y offset:", "Y 偏移：");
      put("YOffset (pixels)", "Y 偏移（像素）");
      put("You need an active window and a ROI ...", "需要一个活动窗口和一个 ROI ...");
      put("You need an open window (Snap/Live).", "需要一个已打开的窗口（拍照/实时）。");
      put("Z Projection", "Z 投影");
      put("Z interpolation method", "Z 插值方式");
      put("Z stage:", "Z 载物台：");
      put("Z-end", "Z 终点");
      put("Z-start", "Z 起点");
      put("Z-step (nm)", "Z 步长（纳米）");
      put("Z:", "Z：");
      put("Zoom in (mouse wheel also works)", "放大（也可用滚轮）");
      put("Zoom in [+]", "放大 [+]");
      put("Zoom out (mouse wheel also works)", "缩小（也可用滚轮）");
      put("Zoom out [-]", "缩小 [-]");
      put("\u00B0", "\u00B0");
      put("\u00B0/\u00B5m", "\u00B0/\u00B5m");
      put("\u00B0/px", "\u00B0/px");
      put("\u00B5\u00B0/px", "\u00B5\u00B0/px");
      put("\u00B5m (\u00B1)", "\u00B5m（\u00B1）");
      put("\u00B5m/\u00B0", "\u00B5m/\u00B0");
      put("a", "a");
      put("all positions", "所有位置");
      put("are found switch off \"Autostretch\" and click \"Full\"  button on each of ", "找到后，请关闭 \"自动拉伸\" 并分别点击每个");
      put("are shown by (un)checking the corresponding controllers in the'Menu->Configure' menu",
            "可通过「菜单→配置」中勾选对应控制器来显示");
      put("autostart plot:", "自动启动绘图：");
      put("b", "b");
      put("background", "背景");
      put("column:", "列：");
      put("constant", "常数");
      put("could not move illumination piezo to home", "无法将照明压电移动到原点");
      put("ffmpeg not found — export cancelled.", "未找到 ffmpeg —— 导出已取消。");
      put("from MDA", "来自多维采集");
      put("hide", "隐藏");
      put("jCheckBox1", "jCheckBox1");
      put("jLabel11", "jLabel11");
      put("jTextField1", "jTextField1");
      put("jTextField2", "jTextField2");
      put("keep planes", "保留各平面");
      put("m\u00B0", "m\u00B0");
      put("max", "最大");
      put("max data points:", "最大数据点数：");
      put("method", "方法");
      put("min", "最小");
      put("min refresh period(ms):", "最小刷新周期（毫秒）：");
      put("ms", "毫秒");
      put("n:       ", "n：");
      put("name", "名称");
      put("nm", "纳米");
      put("not set", "未设置");
      put("pgFocus::getFloatValue() Error reading values from pgFocus: ",
            "pgFocus::getFloatValue() 从 pgFocus 读取数值出错：");
      put("pgFocus::getIntValue() Error reading values from pgFocus: ", "pgFocus::getIntValue() 从 pgFocus 读取数值出错：");
      put("pgFocus::getStringValue() Error reading values from pgFocus: ",
            "pgFocus::getStringValue() 从 pgFocus 读取数值出错：");
      put("places icons in ImageJ toolbar for quick access of commonly-used image manipulation tasks",
            "在 ImageJ 工具栏上放置图标，便于快速使用常用图像处理功能");
      put("read", "读取");
      put("refresh rate in ms", "刷新速率（毫秒）");
      put("row:", "行：");
      put("save result", "保存结果");
      put("setOffsets to ", "将偏移设为 ");
      put("sharpness method", "清晰度算法");
      put("show", "显示");
      put("show graph", "显示图表");
      put("the RGB channels in Micro-Manager.", "Micro-Manager 中的 RGB 通道。");
      put("time points", "时间点");
      put("to", "到");
      put("use fit", "使用拟合");
      put("use max", "使用最大值");
      put("v 1.1", "v 1.1");

      // ---------- ASI 插件（PLogic / Ring TIRF / CRISP）界面文本 ----------
      put("User Manual", "说明书");
      put("Website", "网站");
      put("Update Cells Automatically", "自动更新单元");
      put("Refresh Property Values", "刷新属性值");
      put("Clear Logic Cells", "清除逻辑单元");
      put("Clear Cell States", "清除单元状态");
      put("Open Manual...", "打开说明书...");
      put("Save To Json", "保存为 JSON");
      put("Load From Json", "从 JSON 载入");
      put("Refresh Cells", "刷新单元");
      put("Create PLogic Program", "创建 PLogic 程序");
      put("Refresh Debug", "刷新调试信息");
      put("Custom Clock Src", "自定义时钟源");
      put("Datastore", "数据存储");
      put("Acquisition Scripts", "采集脚本");
      put("Number of Images:", "图像数量：");
      put("Script Delay [ms]:", "脚本延时 [ms]：");
      put("Save Directory:", "保存目录：");
      put("Save File Name:", "保存文件名：");
      put("Shutdown Script:", "关闭脚本：");
      put("Save Format:", "保存格式：");
      put("Scanner Control", "扫描器控制");
      put("Fast Circles Radius Calibration", "快速圆周半径校准");
      put("Number of Circles:", "圆周数量：");
      put("Fast Circles Radius (Degrees):", "快速圆周半径（度）：");
      put("Fast Circles Asymmetry:", "快速圆周不对称度：");
      put("Beam On", "光束开");
      put("Beam Off", "光束关");
      put("Fast Circles On", "快速圆周开");
      put("Fast Circles Off", "快速圆周关");
      put("Set Fast Circles Hz", "设置快速圆周频率");
      put("Calibration Images:", "校准图像数：");
      put("Calibration Start:", "校准起始半径：");
      put("Calibration Increment:", "校准步进：");
      put("Run Calibration Acq", "执行校准采集");
      put("Scanner ", "扫描器 ");
      put("°:", " 轴：");
      put("Fast Circles Rate: 0 Hz", "快速圆周速率：0 Hz");
      put("Save Settings to Flash", "保存设置到闪存");
      put("Setup PLogic", "设置 PLogic");
      put("Start Acquisition", "开始采集");
      put("Stop Acquisition", "停止采集");
      put("1: Log Cal", "1: 记录校准");
      put("2: Dither", "2: 抖动");
      put("3: Set Gain", "3: 设置增益");
      put("Reset Offset", "重置偏移");
      put("Lock", "锁定");
      put("Unlock", "解锁");
      put("Focus Curve Plot", "对焦曲线图");
      put("View Data", "查看数据");
      put("Polling Enabled", "启用轮询");
      put("KF ", "关键帧 ");
      put("FPS: ", "帧率：");
      put("n: ", "点数：");
      put(" and ", " 和 ");
      put("Minimum Exposure", "最小曝光");
      put("Maximum Exposure", "最大曝光");
      put("Nr. Exposures", "曝光档数");
      put("Nr. of Frames per Exposure", "每档曝光帧数");
      put("Spacing Exponent", "间隔指数");
      put("Joystick", "摇杆");
      put("Device", "设备");
      put("Property", "属性");
      put("Multiplier", "倍数");
      put("Button", "按键");
      put("Action", "动作");
      put("Beanshell Script", "BeanShell 脚本");
      put("GamePad: NOT Found", "手柄：未连接");
   }

   private static void put(String english, String chinese) {
      DICTIONARY.put(english, chinese);
   }

   private I18n() {
   }
}
