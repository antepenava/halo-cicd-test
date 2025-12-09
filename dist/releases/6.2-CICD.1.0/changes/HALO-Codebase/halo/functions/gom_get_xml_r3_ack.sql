-- liquibase formatted sql
-- changeset HALO:1764243670786 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_xml_r3_ack.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_xml_r3_ack.sql:null:1cd25b90039c95abef2a5283554b0077765657f0:create

create or replace function halo.gom_get_xml_r3_ack (
    p_master_id          in number,
    p_revision           number,
    p_destination_id     number,
    p_messagenum         number,
    p_type               varchar2,
    p_type_transmission  varchar2,
    p_errors             varchar2,
    p_senderidentifier   varchar2 default null,
    p_receiveridentifier varchar2 default null
) return xmltype is  
------------------------------------------------  
-- Purpose:            This function generates an R3 ICSR (E2B) ACK file   
-- Input/Output:       p_master_id: ID of the ACK record (which should include the ICSR forms), p_revision: revision of the ACK record, 
--                     p_destination_id: ID of the reporting destination (org. entity), 
--                     p_senderidentifier: ICSR senderidentifier
--                     p_type: CA (accepted), CR (Rejected) 
--                     p_type_tranmission: AA (Accepted), AE (Errors), AR (Rejected (unable to read)) 
--                     p_errors: Warnings / Errors
-- Changes:            1.0, 26-09-2021 Created (PSP) (HALO 4.0)  JIRA HAL-115
--                     2.0, 22-02-2023 Updated hardcoded batch fields to null (previous hardcoded default values should never actually be used). Ed. change with no functional impact but eases the readability of the record.
--                     3.0, 08-04-2023 PSP, updated batch date fields https://insife.atlassian.net/browse/HLP-4560
--                     3.1, 14-08-2023 VK, HLP-6070 fixed typos kewordtext, acknowledgment  
--                     3.2, 14-08-2023 PSP, HLP-6076, Updated the URL header, now using EMA rather than the standard ICH header.
--                     3.3, 21-12-2023 VK, HLP-6657 fixed the date format mask for c_1_2 to use YYYYMMDDHH24MISS not YYYYMMDDHH24MMSS
--                     3.4, 06-06-2024 VK, HLP-9414 ACK.M.4 will be populated with the ack creation date and not the case date
--                     3.5, 12-06-2024 VK, HLP-9448 trimed the Ack error message to 250 chars to match the ICH format
--                     3.6, 15-07-2024 VK, HLP-9907 Acks will no include the same raw value of C.1.2 from the inital submission
--                     3.7, 21-02-2025 MG, HLP-12533 Fetching batch date from GOM_E2BR3_C table(N_1_5)
------------------------------------------------  
    l_xmldoc              xmltype;
    l_icsr_c_1_1          varchar2(100);
    l_receiver_identifier varchar2(60) := p_receiveridentifier;
    l_sender_identifier   varchar2(60) := p_senderidentifier;
    l_creationdate        varchar2(50) := to_char(current_timestamp, 'YYYYMMDDHH24MISS');
    l_sqlerrm             varchar2(4000);
    l_batch_number        varchar2(100) := null;
    l_batch_date          varchar2(100) := null;
    l_errors              varchar2(4000 char) := substr(
        nvl(p_errors, 'Loaded without errors'),
        1,
        249
    );
begin  

    -- Get C.1.1 if available
    begin
        select
            c_1_1,
            nvl(batch_number, message_number),
            nvl(c_1_2_raw,
                to_char(c_1_2, 'YYYYMMDDHH24MISS')),
            batch_date
        into
            l_icsr_c_1_1,
            l_batch_number,
            l_creationdate,
            l_batch_date
        from
            gom_e2br3_c
        where
                master_id = p_master_id
            and revision = p_revision;

    exception
        when others then
            select
                xmlelement(
                    e2berror,
                    'Unable to generate and E2B ack (no valid E2B case details are available'
                )
            into l_xmldoc
            from
                dual;

            return l_xmldoc;
    end;

    -- Get receiver- and sender identifiers  

    if l_sender_identifier is null
       or l_receiver_identifier is null
    or l_batch_number is null
    or l_creationdate is null then
        select
            xmlelement(
                e2berror,
                'No receiver/sender identifier found. Please make sure that the submission record is linked to a valid reporting destination.'
            )
        into l_xmldoc
        from
            dual;

        return l_xmldoc;
    end if;

    select
        xmlelement(
            mcci_in200101uv01,
            xmlattributes(
                'XML_1.0' as "ITSVersion",
                'urn:hl7-org:v3 http://eudravigilance.ema.europa.eu/XSD/multicacheschemas/MCCI_IN200101UV01.xsd' as "xsi:schemaLocation"
                ,
                'urn:hl7-org:v3' as "xmlns",
                'http://www.w3.org/1999/XSL/Format' "xmlns:fo",
                'http://www.w3.org/2001/XMLSchema-instance' as "xmlns:xsi"
            ),
            xmlelement(
                "id",
                xmlattributes(
                    p_messagenum as "extension", /* Batch number - Unique for the ack itself */
                    '2.16.840.1.113883.3.989.2.1.3.20' as "root"
                )
            ),
            xmlelement(
                "creationTime",
                xmlattributes(
                    to_char(current_timestamp, 'YYYYMMDDHH24MISS') as "value"
                )
            ),
            xmlelement(
                "responseModeCode",
                xmlattributes(
                    'D' as "code"
                )
            ),
            xmlelement(
                "interactionId",
                xmlattributes(
                    '2.16.840.1.113883.1.6' as "root",
                    'MCCI_IN200101UV01' as "extension"
                )
            ),
            xmlelement(
                mcci_in000002uv01,
                /* ACK.B.r.2 - local report number */
                xmlelement(
                    "id",
                    xmlattributes(
                        p_messagenum || '-ACK' as "extension",
                        '2.16.840.1.113883.3.989.2.1.3.19' as "root"
                    )
                ),
                xmlelement(
                    "creationTime",
                    xmlattributes(
                        l_creationdate as "value"
                    )
                ),
                xmlelement(
                    "interactionId",
                    xmlattributes(
                        'MCCI_IN000002UV01' as "extension",
                        '2.16.840.1.113883.1.6' as "root"
                    )
                ),
                xmlelement(
                    "processingCode",
                    xmlattributes(
                        'P' as "code"
                    )
                ),
                xmlelement(
                    "processingModeCode",
                    xmlattributes(
                        'T' as "code"
                    )
                ),

                -- Acknowledgement type (accept/reject) ACK.A.4 Transmission acknowledgement code (AR code not considered for HALO (unable to read file))
                xmlelement(
                    "acceptAckCode",
                    xmlattributes(
                        'NE' as "code"
                    )
                ), -- NE > We do not want ACKs on ACK file (only E2Bs)
                xmlelement(
                    "receiver",
                    xmlattributes(
                        'RCV' as "typeCode"
                    ),
                    xmlelement(
                    "device",
                        xmlattributes(
                            'DEV' as "classCode",
                            'INSTANCE' as "determinerCode"
                        ),
                        xmlelement(
                    "id",
                            xmlattributes(  
                        /* ACK.B.r3 ICSR Message Ack receiver */
                                l_receiver_identifier as "extension",
                                '2.16.840.1.113883.3.989.2.1.3.16' as "root"
                            )
                        )
                    )
                ),
                xmlelement(
                    "sender",
                    xmlattributes(
                        'SND' as "typeCode"
                    ),
                    xmlelement(
                    "device",
                        xmlattributes(
                            'DEV' as "classCode",
                            'INSTANCE' as "determinerCode"
                        ),
                        xmlelement(
                    "id",  
                        /* ACK.B.r.4: ICSR Message ACK Sender */
                            xmlattributes(
                                l_sender_identifier as "extension",
                                '2.16.840.1.113883.3.989.2.1.3.15' as "root"
                            )
                        )
                    )
                ),
                xmlelement(
                    "attentionLine",
                    xmlelement(
                        "keyWordText",
                        xmlattributes(
                            '1' as "code",
                            '2.16.840.1.113883.3.989.2.1.1.24' as "codeSystem",
                            '2.0' as "codeSystemVersion",
                            'dateOfIcsrMessageCreation' as "displayName"
                        )
                    ),
                    -- ACK.B.r.5: Date of ICSR Message Creation (c.1.2 from original ICSR)
                    xmlelement(
                        "value",
                        xmlattributes(
                            'TS' as "xsi:type",
                            l_creationdate as "value"
                        )
                    )
                ), /* attentionLine */

                /* ACK.B.r.6: Acknowledgement Code for a ICSR Message */
                xmlelement(
                    "acknowledgement",
                    xmlattributes(p_type as "typeCode"),
                    xmlelement(
                        "targetMessage",
                        /* ACK.B.r.1: ICSR Message Number */
                        xmlelement(
                            "id",
                            xmlattributes(
                                l_icsr_c_1_1 as "extension",
                                '2.16.840.1.113883.3.989.2.1.3.1' as "root"
                            )
                        )
                    ), /* targetMessage */
                    xmlelement(
                        "acknowledgementDetail",
                        xmlelement(
                            "text",
                            l_errors
                        )
                    ) /* acknowledgementDetail */
                ) /* acknowledgement */
            ), -- End MCCI_IN000002UV01

            -- Message part
            xmlelement(
                "receiver",
                xmlattributes(
                    'RCV' as "typeCode"
                ),
                xmlelement(
                "device",
                    xmlattributes(
                        'DEV' as "classCode",
                        'INSTANCE' as "determinerCode"
                    ),
                    xmlelement(
                "id",
                        xmlattributes(  
                        /* ACK.B.r3 ICSR Message Ack receiver */
                            l_receiver_identifier as "extension",
                            '2.16.840.1.113883.3.989.2.1.3.18' as "root"
                        )
                    )
                ) /* Device */
            ), /* Receiver */
            xmlelement(
                "sender",
                xmlattributes(
                    'SND' as "typeCode"
                ),
                xmlelement(
                "device",
                    xmlattributes(
                        'DEV' as "classCode",
                        'INSTANCE' as "determinerCode"
                    ),
                    xmlelement(
                "id",  
                        /* ACK.B.r.4: ICSR Message ACK Sender */
                        xmlattributes(
                            l_sender_identifier as "extension",
                            '2.16.840.1.113883.3.989.2.1.3.17' as "root"
                        )
                    )
                ) /* Device */
            ), /* Receiver */
            xmlelement(
                "attentionLine",
                xmlelement(
                    "keyWordText",
                    xmlattributes(
                        '2' as "code",
                        '2.16.840.1.113883.3.989.2.1.1.24' as "codeSystem",
                        '2.0' as "codeSystemVersion",
                        'acknowledgementLocalMessageNumber' as "displayName"
                    )
                ),
                xmlelement(
                    "value",
                    xmlattributes(
                        p_messagenum as "extension",
                        '2.16.840.1.113883.3.989.2.1.3.21' as "root",
                        'II' as "xsi:type"
                    )
                )
            ), /* attentionLine */
            xmlelement(
                "attentionLine",
                xmlelement(
                    "keyWordText",
                    xmlattributes(
                        '3' as "code",
                        '2.16.840.1.113883.3.989.2.1.1.24' as "codeSystem",
                        '2.0' as "codeSystemVersion",
                        'dateOfIcsrBatchTransmission' as "displayName"
                    )
                ),
                xmlelement(
                    "value",
                    xmlattributes(
                        l_batch_date as "value",
                        'TS' as "xsi:type"
                    )
                )
            ), /* attentionLine */

            xmlelement(
                "acknowledgement",
                xmlattributes(p_type_transmission as "typeCode"),
                xmlelement(
                    "targetBatch",
                    xmlelement(
                        "id",
                        xmlattributes(
                            l_batch_number as "extension",
                            '2.16.840.1.113883.3.989.2.1.3.22' as "root"
                        )
                    )
                ),
                xmlelement(
                    "acknowledgementDetail",
                    xmlelement(
                        "text",
                        l_errors
                    )
                ) /* acknowledgementDetail */
            ) /* acknowledgement */
        ) e2b -- End MCCI_IN200101UV0
    into l_xmldoc
    from
        gom_e2br3_c
    where
            gom_e2br3_c.master_id = p_master_id
        and gom_e2br3_c.revision = p_revision;

    select
        xmlroot(l_xmldoc,
        version '1.0" encoding="utf-8')
    into l_xmldoc
    from
        dual;

    return l_xmldoc;
exception
    when others then
        l_sqlerrm := sqlerrm;
        select
            xmlelement(
                e2berror,
                'Unable to generate E2B file for record '
                || p_master_id
                || '. '
                || l_sqlerrm
            )
        into l_xmldoc
        from
            dual;

        return l_xmldoc;
end;
/

