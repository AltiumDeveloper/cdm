# Bounded context: Software

Models the embedded software of a Renesas 365 solution: software projects with their releases and build artifacts, device configurations (with revisions) and their pin assignments, AI models, and human interface device (HID) projects with their capacitive touch configurations, tuning results and monitoring logs. In Renesas 365 the software project is the software part of a solution, edited in the built-in Web IDE or in e² studio; a device configuration there also covers the ports, package information and peripherals of a hardware component.

HTML page: [subsets/software/](../subsets/software/)

## In the product

- [Renesas 365](https://www.altium.com/documentation/altium-365/renesas-365) (primary)
- [Electronic System Design](https://www.altium.com/documentation/altium-365/esd#using_the_device_configuration)

## Classes

- [AI Model](classes/sft_AIModel.md) (`sft_AIModel`): AI model artifact in context of a workspace · Artifact · GRID `grid:workspace:{workspace-id}:software:ai-model/{id}`
- [Build Artifact](classes/sft_BuildArtifact.md) (`sft_BuildArtifact`): Artifact
- [Device Configuration](classes/sft_DeviceConfiguration.md) (`sft_DeviceConfiguration`): The configuration of a device (e.g. an MCU placed as a hardware component in an ESD document), covering its ports, package information, peripherals and pin assignments. · Artifact · API SftDevCfgDeviceConfiguration · GRID `grid:workspace:{workspace-id}:software:device-configuration/{id}`
- [Device Configuration Revision](classes/sft_DeviceConfigurationRevision.md) (`sft_DeviceConfigurationRevision`): Artifact · API SftDevCfgDeviceConfigurationRevision · GRID `grid:workspace:{workspace-id}:software:device-configuration-revision/{id}`
- [Human Interface Device Project](classes/sft_HidProject.md) (`sft_HidProject`): A human interface device (HID) project of a Renesas 365 solution: the setup of the capacitive touch inputs, such as buttons, sliders and wheels, of a device. · Activity · GRID `grid:workspace:{workspace-id}:software:hid-project/{id}`
- [Pin Assignment](classes/sft_PinAssignment.md) (`sft_PinAssignment`): The assignment of a function to one pin of a device, identified by pin number and name. · Resource
- [Pin Assignment Model](classes/sft_PinAssignmentModel.md) (`sft_PinAssignmentModel`): The set of pin assignments of a device, one part of its device configuration alongside ports, package information and peripherals. · Resource
- [Software Project](classes/sft_SoftwareProject.md) (`sft_SoftwareProject`): The software part of a Renesas 365 solution, developed in the built-in Web IDE (based on the Theia framework) or in e² studio; it can also be created with an external repository type. · Activity · API SftSoftwareProject · GRID `grid:workspace:{workspace-id}:software:software-project/{id}`
- [Software Release](classes/sft_SoftwareRelease.md) (`sft_SoftwareRelease`): Artifact · GRID `grid:workspace:{workspace-id}:software:software-release/{id}`
- [Touch Configuration](classes/sft_TouchConfiguration.md) (`sft_TouchConfiguration`): The capacitive touch setup of a device: its touch interfaces (such as buttons, sliders and wheels) with the pins they use, and the groups they are sensed in. · Artifact · GRID `grid:workspace:{workspace-id}:software:touch-configuration/{id}`
- [Touch Group Configuration](classes/sft_TouchGroupConfiguration.md) (`sft_TouchGroupConfiguration`): A group of touch interfaces of a touch configuration that share one sensing method (self or mutual capacitance) and its settings. · Resource
- [Touch Interface](classes/sft_TouchInterface.md) (`sft_TouchInterface`): A touch input of a touch configuration, such as a button, slider or wheel, sensed through one or more pins of the device. · Resource
- [Touch Interface Pin](classes/sft_TouchInterfacePin.md) (`sft_TouchInterfacePin`): A device pin that a touch interface is sensed through, with the resistance on its sensor line. · Resource
- [Touch Measurement Packet](classes/sft_TouchMeasurementPacket.md) (`sft_TouchMeasurementPacket`): The measurement results a device reported at one point in time, with a header of metadata. · Resource
- [Touch Measurement Value](classes/sft_TouchMeasurementValue.md) (`sft_TouchMeasurementValue`): One named value in a measurement packet, such as the measurement of a button or the threshold of a slider. · Resource
- [Touch Monitoring Log](classes/sft_TouchMonitoringLog.md) (`sft_TouchMonitoringLog`): A record of the capacitive touch measurements a device reported while running a touch configuration, as a series of measurement packets over time. · Artifact · GRID `grid:workspace:{workspace-id}:software:touch-monitoring-log/{id}`
- [Touch Tuning Parameters](classes/sft_TouchTuningParameters.md) (`sft_TouchTuningParameters`): The tuned sensing parameters of one touch interface in one group: detection settings (threshold, hysteresis and offset), parasitic capacitances, drive and measurement timing, and the settings of the device's capacitive touch sensing unit (CTSU). · Resource
- [Touch Tuning Result](classes/sft_TouchTuningResult.md) (`sft_TouchTuningResult`): The outcome of tuning a touch configuration: the sensing parameters determined for its touch interfaces and groups. · Artifact · GRID `grid:workspace:{workspace-id}:software:touch-tuning-result/{id}`
