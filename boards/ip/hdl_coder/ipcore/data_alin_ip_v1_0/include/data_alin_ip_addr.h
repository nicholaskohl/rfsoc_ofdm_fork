/*
 * File Name:         ipcore/data_alin_ip_v1_0/include/data_alin_ip_addr.h
 * Description:       C Header File
 * Created:           2026-10-18 15:33:10
*/

#ifndef DATA_ALIN_IP_H_
#define DATA_ALIN_IP_H_

#define  IPCore_Reset_data_alin_ip                           0x0  //write 0x1 to bit 0 to reset IP core
#define  IPCore_Enable_data_alin_ip                          0x4  //enabled (by default) when bit 0 is 0x1
#define  IPCore_PacketSize_AXI4_Stream_Master_data_alin_ip   0x8  //Packet size for AXI4-Stream Master interface, the default value is 4096. The TLAST output signal of the AXI4-Stream Master interface is generated based on the packet size.
#define  IPCore_Timestamp_data_alin_ip                       0xC  //contains unique IP timestamp (yymmddHHMM): 2610181533

#endif /* DATA_ALIN_IP_H_ */
