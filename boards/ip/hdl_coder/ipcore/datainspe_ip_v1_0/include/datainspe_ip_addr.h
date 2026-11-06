/*
 * File Name:         ipcore/datainspe_ip_v1_0/include/datainspe_ip_addr.h
 * Description:       C Header File
 * Created:           2026-10-31 19:25:17
*/

#ifndef DATAINSPE_IP_H_
#define DATAINSPE_IP_H_

#define  IPCore_Reset_datainspe_ip       0x0  //write 0x1 to bit 0 to reset IP core
#define  IPCore_Enable_datainspe_ip      0x4  //enabled (by default) when bit 0 is 0x1
#define  IPCore_Timestamp_datainspe_ip   0x8  //contains unique IP timestamp (yymmddHHMM): 2610311925
#define  frame_size_Data_datainspe_ip    0x108  //data register for Inport frame_size

#endif /* DATAINSPE_IP_H_ */
