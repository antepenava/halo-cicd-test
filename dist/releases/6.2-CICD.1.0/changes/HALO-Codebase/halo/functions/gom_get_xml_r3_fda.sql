-- liquibase formatted sql
-- changeset HALO:1764324485190 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_xml_r3_fda.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_xml_r3_fda.sql:null:344771f6d6abab0f21f3bf816a9b434dbd905867:create

create or replace function halo.gom_get_xml_r3_fda (
    p_master_id               in number,
    p_revision                number,
    p_sender_destination_id   number,
    p_messagenum              number,
    p_senderidentifier        varchar2 default null,
    p_receiveridentifier      varchar2 default null,
    p_blinding                number default null,
    p_privacy                 number default null,
    p_primaryproductid        number default null,
    p_primaryproducttradename varchar2 default null,
    p_primaryproductauthno    varchar2 default null,
    p_timeline                number,
    p_expedited               varchar2
) return xmltype is   
------------------------------------------------   
-- Purpose:            This function generates an R3 ICSR (E2B) file against the FDA xsd schema
-- Input/Output:       p_master_id: ID of the ICSR record to populate into the xml, p_revision: revision of the icsr record, p_destination_id: ID of the reporting destination (org. entity), p_senderidentifier: ICSR senderidentifier ()   
-- Changes:            1.0, 31-JAN-2025 Created (VK) (HALO 6.1)   

    l_xmldoc                       xmltype;
    l_receiver_identifier          varchar2(60) := p_receiveridentifier;
    l_sender_identifier            varchar2(60) := p_senderidentifier;
    l_creationdate                 varchar2(50) := to_char(current_timestamp, 'YYYYMMDDHH24MISSTZHTZM');
    l_parentdetails                number := 0;
    l_caseblindingstatus           varchar2(100) := gom_case_blinding_status(p_master_id, p_revision);
    l_testscount                   number;
    l_medhistorycount              number;
    l_parentmedhistorycount        number;
    l_parentdrughistcount          number;
    l_drughistcount                number;
    l_sqlerrm                      varchar2(4000);
    l_xireplace                    varchar2(2) := 'GB'; -- Replace XI with GB unless reporting to EMA and MHRA (see below)  
    l_sendere2btype                number;
    l_patientprivacy               number :=
        case
            when p_privacy = 3 then
                0
            else
                p_privacy
        end; -- If privacy only covers reporters, then show patient data
    l_reporterprivacy              number :=
        case
            when p_privacy = 3 then
                1
            else
                p_privacy
        end; -- If privacy only covers reporters, then show patient data
    l_generate_new_case_identifier varchar2(50) := nvl(
        gom_get_common_profile_value('Submission', 'Generate and send new Case Identifier (C.1.1)'),
        'No'
    );
    l_case_identifier              varchar2(100) := '';
    l_combo                        varchar2(32);
begin   
    -- Workaround until all countries accept the XI country code - if not supported, replace with GB.   
    -- This is not made as a system switch as it is considered an exception that should be removed when authorities are aligned.  
    if l_receiver_identifier in ( 'EVCTMTEST', 'EVCTMPROD', 'EVTEST', 'EVHUMAN', 'MHRAUKTEST',
                                  'MHRAUK' ) then
        l_xireplace := 'XI';
    end if;  
    -------------------

    begin
        -- Get the sender type (reg. / pharm. comp.)
        select
            nvl(e2b_type, 1)
        into l_sendere2btype
        from
                 gom_process_master m
            join gom_orgentities o on o.orgentities_id = m.master_id
                                      and m.revision = o.revision
                                      and m.master_id = p_sender_destination_id
                                      and m.current_revision = 1;

        if l_sendere2btype is null then
            l_sendere2btype := 1;
        end if;
    exception
        when others then
            l_sendere2btype := 1; -- Default to pharmaceutical company for backwards comp.
    end;

    -- Get drug history count  
    select
        count(1)
    into l_parentdrughistcount
    from
        gom_e2br3_d_10_8_r
    where
            gom_e2br3_d_10_8_r.master_id = p_master_id
        and gom_e2br3_d_10_8_r.revision = p_revision;  

    -- Get drug history count  
    select
        count(1)
    into l_drughistcount
    from
        gom_e2br3_d_8_r
    where
            gom_e2br3_d_8_r.master_id = p_master_id
        and gom_e2br3_d_8_r.revision = p_revision;  

    -- Get test count  
    select
        count(1)
    into l_testscount
    from
        gom_e2br3_f_r
    where
            gom_e2br3_f_r.master_id = p_master_id
        and gom_e2br3_f_r.revision = p_revision;  

    -- Get parent med hist count  
    select
        count(1)
    into l_parentmedhistorycount
    from
        gom_e2br3_d_10_7_1_r
    where
            gom_e2br3_d_10_7_1_r.master_id = p_master_id
        and gom_e2br3_d_10_7_1_r.revision = p_revision;  

    -- Get parent med hist count  
    select
        count(1)
    into l_medhistorycount
    from
        gom_e2br3_d_7_1_r
    where
            gom_e2br3_d_7_1_r.master_id = p_master_id
        and gom_e2br3_d_7_1_r.revision = p_revision;

    if l_generate_new_case_identifier = 'Yes' then
        select
            c_2_r.c_2_r_3
            || '-'
            || gom_get_common_profile_value('Submission', 'DEFAULT R3 SENDERIDENTIFIER')
            || '-'
            || p_master_id
        into l_case_identifier
        from
            gom_e2br3_c_2_r c_2_r
        where
                c_2_r.master_id = p_master_id
            and c_2_r.revision = 1
            and c_2_r.c_2_r_5 = 1
            and rownum = 1;

    end if;

    -- Get receiver- and sender identifiers   

    if l_sender_identifier is null
       or l_receiver_identifier is null then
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
    -- Check if parent section is applicable  
    select
        count(1)
    into l_parentdetails
    from
        gom_e2br3_d_10_7_1_r
    where
            master_id = p_master_id
        and revision = p_revision;

    if l_parentdetails = 0 then
        select
            count(1)
        into l_parentdetails
        from
            gom_e2br3_d_10_8_r
        where
                master_id = p_master_id
            and revision = p_revision;

    end if;

    select
        decode(
            count(id),
            0,
            'false',
            'true'
        )
    into l_combo
    from
        gom_e2br3_g_k g
    where
            master_id = p_master_id
        and revision = p_revision
        and product_type = 4;

    select
        xmlelement(
            mcci_in200100uv01,
            xmlattributes(
                'urn:hl7-org:v3' as "xmlns",
                'http://www.w3.org/2001/XMLSchema-instance' as "xmlns:xsi",
                'XML_1.0' as "ITSVersion",
                'urn:hl7-org:v3 https://www.accessdata.fda.gov/icsr/schema/cvm/schemas/vich/multicacheschemas/MCCI_IN200100UV01.xsd' as
                "xsi:schemaLocation"
            ),
            xmlelement(
                "id",
                xmlattributes(
                    p_messagenum as "extension", /* Batch number */
                    '2.16.840.1.113883.3.989.2.1.3.22' as "root"
                )
            ),
            xmlelement(
                "creationTime",
                xmlattributes(
                    l_creationdate as "value"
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
                    'MCCI_IN200100UV01' as "extension"
                )
            ),
            xmlelement(
                "name",
                xmlattributes(
                    '1' as "code", /* ICSR */
                    '2.16.840.1.113883.3.989.2.1.1.1' as "codeSystem"
                )
            ),
            xmlelement(
                porr_in049016uv,
                xmlelement(
                    "id",
                    xmlattributes(
                            case
                                when l_generate_new_case_identifier = 'Yes' then
                                    l_case_identifier
                                else
                                    c_1_1
                            end
                        as "extension",
                        '2.16.840.1.113883.3.989.2.1.3.1' as "root"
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
                        '2.16.840.1.113883.1.6' as "root",
                        'PORR_IN049016UV' as "extension"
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
                xmlelement(
                    "acceptAckCode",
                    xmlattributes(
                        'AL' as "code"
                    )
                ),  -- Always send ACKs for E2B files 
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
                                l_receiver_identifier as "extension" /* N.2.r.3 */,
                                '2.16.840.1.113883.3.989.2.1.3.12' as "root"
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
                            xmlattributes(
                                l_sender_identifier as "extension", /* 'N.2.r.3'  */
                                '2.16.840.1.113883.3.989.2.1.3.11' as "root"
                            )
                        )
                    )
                ),
                xmlelement(
                    "controlActProcess",
                    xmlattributes(
                        'CACT' as "classCode",
                        'EVN' as "moodCode"
                    ),
                    xmlelement(
                        "code",
                        xmlattributes(
                            'PORR_TE049016UV' as "code",
                            '2.16.840.1.113883.1.18' as "codeSystem"
                        )
                    ),
                    xmlelement(
                        "effectiveTime",
                        xmlattributes(
                            l_creationdate as "value"
                        )
                    ),
                    xmlelement(
                        "subject",
                        xmlattributes(
                            'SUBJ' as "typeCode"
                        ),
                        xmlelement(
                        "investigationEvent",
                            xmlattributes(
                                'INVSTG' as "classCode",
                                'EVN' as "moodCode"
                            ),
                            xmlelement(
                                "id",
                                xmlattributes(
                                    '2.16.840.1.113883.3.989.2.1.3.1' as "root",
                                        case
                                            when l_generate_new_case_identifier = 'Yes' then
                                                l_case_identifier
                                            else
                                                c_1_1
                                        end
                                    as "extension"
                                )
                            ),
                            xmlelement(
                                "id",
                                xmlattributes(
                                    '2.16.840.1.113883.3.989.2.1.3.2' as "root",
                                    nvl(c_1_8_1, c_1_1) as "extension"
                                )
                            ),
                            xmlelement(
                                "code",
                                xmlattributes(
                                    'PAT_ADV_EVNT' as "code",
                                    '2.16.840.1.113883.5.4' as "codeSystem"
                                )
                            ),
                            xmlelement(
                                "text",
                                replace(h_1, '\\', '/')
                            ),
                            xmlelement(
                                "statusCode",
                                xmlattributes(
                                    'active' as "code"
                                )
                            ),
                            xmlelement(
                                "effectiveTime",
                                xmlelement(
                                    "low",
                                    xmlattributes(
                                        c_1_4 as "value"
                                    )
                                )
                            ),
                            xmlelement(
                                "availabilityTime",
                                xmlattributes(
                                    c_1_5 as "value"
                                )
                            ),
                            (
                                select
                                    xmlagg(xmlelement(
                                        "reference",
                                           xmlattributes(
                                            'REFR' as "typeCode"
                                        ),
                                           xmlelement(
                                        "document",
                                           xmlattributes(
                                                'DOC' as "classCode",
                                           'EVN' as "moodCode"
                                            ),
                                           xmlelement(
                                                "code",
                                           xmlattributes(
                                                    '1' as "code",
                                           '2.16.840.1.113883.3.989.2.1.1.27' as "codeSystem",
                                           '2.0' as "codeSystemVersion",
                                           'documentsHeldBySender' as "displayName"
                                                )
                                            ),
                                           decode(
                                                gom_e2b_r3_is_null_flavor(title),
                                                null,
                                                null,
                                                1,
                                                xmlelement("title",
                                                           xmlattributes(title as "nullFlavor")),
                                                xmlelement("title", title)
                                            ),
                                           case
                                               when filename is not null
                                                    and object_store_ref_key is not null then
                                                        xmlelement(
                                                            "text",
                                                   xmlattributes(
                                                                nvl(description, 'application/pdf') as "mediaType",
                                                   'B64' as "representation"
                                                            ),
                                                            apex_web_service.blob2clobbase64(gom_download_s3_object_blob(p_object => object_store_ref_key
                                                            ))
                                                        )
                                           end
                                        )
                                    ))
                                from
                                    gom_attachment
                                where
                                        gom_attachment.master_id = gom_e2br3_c.master_id
                                    and gom_attachment.revision = gom_e2br3_c.revision
                                    and(
                                        select
                                            lv_numval4
                                        from
                                            gom_lv
                                        where
                                                lv_refid = 621
                                            and lv_charval2 = gom_attachment.comments
                                    ) = 2 /* Additional documents */
                            ),
                            (
                                select
                                    xmlagg(xmlelement(
                                        "reference",
                                           xmlattributes(
                                            'REFR' as "typeCode"
                                        ),
                                           xmlelement(
                                        "document",
                                           xmlattributes(
                                                'DOC' as "classCode",
                                           'EVN' as "moodCode"
                                            ),
                                           xmlelement(
                                                "code",
                                           xmlattributes(
                                                    '2' as "code",
                                           '2.16.840.1.113883.3.989.2.1.1.27' as "codeSystem",
                                           '2.0' as "codeSystemVersion",
                                           'literatureReference' as "displayName"
                                                )
                                            ),
                                           case
                                               when filename is not null
                                                    and object_store_ref_key is not null then
                                                        xmlelement(
                                                            "text",
                                                   xmlattributes(
                                                                nvl(description, 'application/pdf') as "mediaType",
                                                   'B64' as "representation"
                                                            ),
                                                            apex_web_service.blob2clobbase64(gom_download_s3_object_blob(p_object => object_store_ref_key
                                                            ))
                                                        )
                                           end,
                                           decode(
                                                gom_e2b_r3_is_null_flavor(title),
                                                null,
                                                null,
                                                1,
                                                xmlelement("bibliographicDesignationText",
                                                           xmlattributes(title as "nullFlavor")),
                                                xmlelement("bibliographicDesignationText", title)
                                            )
                                        )
                                    ))
                                from
                                    gom_attachment
                                where
                                        gom_attachment.master_id = gom_e2br3_c.master_id
                                    and gom_attachment.revision = gom_e2br3_c.revision
                                    and(
                                        select
                                            lv_numval4
                                        from
                                            gom_lv
                                        where
                                                lv_refid = 621
                                            and lv_charval2 = gom_attachment.comments
                                    ) = 1 /* Literature */
                            ),
                            xmlelement(
                                "component",
                                xmlattributes(
                                    'COMP' as "typeCode"
                                ),
                                xmlelement(
                                "adverseEventAssessment",
                                    xmlattributes(
                                        'INVSTG' as "classCode",
                                        'EVN' as "moodCode"
                                    ),
                                    xmlelement(
                                        "subject1",
                                        xmlattributes(
                                            'SBJ' as "typeCode"
                                        ),
                                        xmlelement(
                                        "primaryRole",
                                            xmlattributes('INVSBJ' as "classCode"),
                                            xmlelement(
                                                "player1",
                                                xmlattributes(
                                                    'PSN' as "classCode",
                                                    'INSTANCE' as "determinerCode"
                                                ),   

                        -- Mandatory  
                                                decode(
                                                    gom_e2b_r3_is_null_flavor(d_1),
                                                    null,
                                                    null,
                                                    1,
                                                    xmlelement("name",
                                                               xmlattributes(d_1 as "nullFlavor")),
                                                    decode(l_patientprivacy,
                                                           1,
                                                           xmlelement("name",
                                                                      xmlattributes('MSK' as "nullFlavor")),
                                                           xmlelement("name", d_1))
                                                ),
                                                    case
                                                        when d_5 is not null then
                                                            decode(
                                                                gom_e2b_r3_is_null_flavor(d_5),
                                                                1,
                                                                xmlelement("administrativeGenderCode",
                                                                           xmlattributes(d_5 as "nullFlavor")),
                                                                xmlelement(
                                                                    "administrativeGenderCode",
                                                                   xmlattributes(
                                                                        d_5 as "code",
                                                                   '1.0.5218' as "codeSystem"
                                                                    )
                                                                )
                                                            )
                                                    end,
                                                    case
                                                        when d_2_1 is not null then
                                                            decode(
                                                                gom_e2b_r3_is_null_flavor(d_2_1),
                                                                1,
                                                                xmlelement("birthTime",
                                                                           xmlattributes(d_2_1 as "nullFlavor")),
                                                                decode(l_patientprivacy,
                                                                       1,
                                                                       xmlelement("birthTime",
                                                                                  xmlattributes('MSK' as "nullFlavor")),
                                                                       xmlelement("birthTime",
                                                                                  xmlattributes(d_2_1 as "value")))
                                                            )
                                                    end,
                                                    case
                                                        when d_9_1 is not null then
                                                            decode(
                                                                gom_e2b_r3_is_null_flavor(d_9_1),
                                                                1,
                                                                xmlelement("deceasedTime",
                                                                           xmlattributes(d_9_1 as "nullFlavor")),
                                                                xmlelement("deceasedTime",
                                                                           xmlattributes(d_9_1 as "value"))
                                                            )
                                                    end,
                                                    case
                                                        when d_1_1_1 is not null then
                                                            xmlelement(
                                                                "asIdentifiedEntity",
                                                                xmlattributes('IDENT' as "classCode"),
                                                                decode(
                                                                    gom_e2b_r3_is_null_flavor(d_1_1_1),
                                                                    null,
                                                                    null,
                                                                    1,
                                                                    xmlelement(
                                                                        "id",
                                                                       xmlattributes(
                                                                            d_1_1_1 as "nullFlavor",
                                                                       '2.16.840.1.113883.3.989.2.1.3.7' as "root"
                                                                        )
                                                                    ),
                                                                    decode(l_patientprivacy,
                                                                           1,
                                                                           xmlelement(
                                                                        "id",
                                                                              xmlattributes(
                                                                            'MSK' as "nullFlavor",
                                                                              '2.16.840.1.113883.3.989.2.1.3.7' as "root"
                                                                        )
                                                                    ),
                                                                           xmlelement(
                                                                        "id",
                                                                              xmlattributes(
                                                                            d_1_1_1 as "extension",
                                                                              '2.16.840.1.113883.3.989.2.1.3.7' as "root"
                                                                        )
                                                                    ))
                                                                ),
                                                                xmlelement(
                                                                    "code",
                                                                    xmlattributes(
                                                                        '1' as "code",
                                                                        '2.16.840.1.113883.3.989.2.1.1.4' as "codeSystem",
                                                                        '2.0' as "codeSystemVersion",
                                                                        'GP' as "displayName"
                                                                    )
                                                                )
                                                            )
                                                    end,
                                                    case
                                                        when d_1_1_2 is not null then
                                                            xmlelement(
                                                                "asIdentifiedEntity",
                                                                xmlattributes('IDENT' as "classCode"),
                                                                decode(
                                                                    gom_e2b_r3_is_null_flavor(d_1_1_2),
                                                                    null,
                                                                    null,
                                                                    1,
                                                                    xmlelement(
                                                                        "id",
                                                                       xmlattributes(
                                                                            d_1_1_2 as "nullFlavor",
                                                                       '2.16.840.1.113883.3.989.2.1.3.8' as "root"
                                                                        )
                                                                    ),
                                                                    decode(l_patientprivacy,
                                                                           1,
                                                                           xmlelement(
                                                                        "id",
                                                                              xmlattributes(
                                                                            'MSK' as "nullFlavor",
                                                                              '2.16.840.1.113883.3.989.2.1.3.8' as "root"
                                                                        )
                                                                    ),
                                                                           xmlelement(
                                                                        "id",
                                                                              xmlattributes(
                                                                            d_1_1_2 as "extension",
                                                                              '2.16.840.1.113883.3.989.2.1.3.8' as "root"
                                                                        )
                                                                    ))
                                                                ),
                                                                xmlelement(
                                                                    "code",
                                                                    xmlattributes(
                                                                        '2' as "code",
                                                                        '2.16.840.1.113883.3.989.2.1.1.4' as "codeSystem",
                                                                        '2.0' as "codeSystemVersion",
                                                                        'Specialist' as "displayName"
                                                                    )
                                                                )
                                                            )
                                                    end,
                                                    case
                                                        when d_1_1_3 is not null then
                                                            xmlelement(
                                                                "asIdentifiedEntity",
                                                                xmlattributes('IDENT' as "classCode"),
                                                                decode(
                                                                    gom_e2b_r3_is_null_flavor(d_1_1_3),
                                                                    null,
                                                                    null,
                                                                    1,
                                                                    xmlelement(
                                                                        "id",
                                                                       xmlattributes(
                                                                            d_1_1_3 as "nullFlavor",
                                                                       '2.16.840.1.113883.3.989.2.1.3.9' as "root"
                                                                        )
                                                                    ),
                                                                    decode(l_patientprivacy,
                                                                           1,
                                                                           xmlelement(
                                                                        "id",
                                                                              xmlattributes(
                                                                            'MSK' as "nullFlavor",
                                                                              '2.16.840.1.113883.3.989.2.1.3.9' as "root"
                                                                        )
                                                                    ),
                                                                           xmlelement(
                                                                        "id",
                                                                              xmlattributes(
                                                                            d_1_1_3 as "extension",
                                                                              '2.16.840.1.113883.3.989.2.1.3.9' as "root"
                                                                        )
                                                                    ))
                                                                ),
                                                                xmlelement(
                                                                    "code",
                                                                    xmlattributes(
                                                                        '3' as "code",
                                                                        '2.16.840.1.113883.3.989.2.1.1.4' as "codeSystem",
                                                                        '2.0' as "codeSystemVersion",
                                                                        'Hospital Record' as "displayName"
                                                                    )
                                                                )
                                                            )
                                                    end,
                                                    case
                                                        when d_1_1_4 is not null then
                                                            xmlelement(
                                                                "asIdentifiedEntity",
                                                                xmlattributes('IDENT' as "classCode"),
                                                                decode(
                                                                    gom_e2b_r3_is_null_flavor(d_1_1_4),
                                                                    null,
                                                                    null,
                                                                    1,
                                                                    xmlelement(
                                                                        "id",
                                                                       xmlattributes(
                                                                            d_1_1_4 as "nullFlavor",
                                                                       '2.16.840.1.113883.3.989.2.1.3.10' as "root"
                                                                        )
                                                                    ),
                                                                    decode(l_patientprivacy,
                                                                           1,
                                                                           xmlelement(
                                                                        "id",
                                                                              xmlattributes(
                                                                            'MSK' as "nullFlavor",
                                                                              '2.16.840.1.113883.3.989.2.1.3.10' as "root"
                                                                        )
                                                                    ),
                                                                           xmlelement(
                                                                        "id",
                                                                              xmlattributes(
                                                                            d_1_1_4 as "extension",
                                                                              '2.16.840.1.113883.3.989.2.1.3.10' as "root"
                                                                        )
                                                                    ))
                                                                ),
                                                                xmlelement(
                                                                    "code",
                                                                    xmlattributes(
                                                                        '4' as "code",
                                                                        '2.16.840.1.113883.3.989.2.1.1.4' as "codeSystem",
                                                                        '2.0' as "codeSystemVersion",
                                                                        'Investigation' as "displayName"
                                                                    )
                                                                )
                                                            )
                                                    end,   

                   -- Parent  

                                                    case
                                                        when d_10_1 is not null
                                                             or d_10_6 is not null
                                                             or d_10_2_1 is not null
                                                             or d_10_2_2a is not null
                                                             or d_10_3 is not null
                                                             or d_10_4 is not null
                                                             or d_10_5 is not null
                                                             or l_parentdetails > 0 then
                                                            xmlelement(
                                                                "role",
                                                                xmlattributes('PRS' as "classCode"),
                                                                xmlelement(
                                                                    "code",
                                                                    xmlattributes(
                                                                        'PRN' as "code",
                                                                        '2.16.840.1.113883.5.111' as "codeSystem"
                                                                    )
                                                                ) end,
                                                                    case
                                                                        when l_parentdetails > 0
                                                                             or d_10_1 is not null
                                                                             or d_10_6 is not null
                                                                             or d_10_2_1 is not null
                                                                             or d_10_2_2a is not null
                                                                             or d_10_3 is not null
                                                                             or d_10_4 is not null
                                                                             or d_10_5 is not null
                                                                             or l_parentmedhistorycount > 0
                                                                             or d_10_7_2 is not null
                                                                             or l_parentdrughistcount > 0 then
                                                                            xmlelement(
                                                                                "associatedPerson",
                                                                                xmlattributes(
                                                                                    'PSN' as "classCode",
                                                                                    'INSTANCE' as "determinerCode"
                                                                                ),
                                                                                decode(
                                                                                    gom_e2b_r3_is_null_flavor(d_10_1),
                                                                                    null,
                                                                                    xmlelement("name",
                                                                                               xmlattributes('UNK' as "nullFlavor")),
                                                                                    1,
                                                                                    xmlelement("name",
                                                                                               xmlattributes(d_10_1 as "nullFlavor"))
                                                                                               ,
                                                                                    decode(l_patientprivacy,
                                                                                           1,
                                                                                           xmlelement("name",
                                                                                                      xmlattributes('MSK' as "nullFlavor"
                                                                                                      )),
                                                                                           xmlelement("name", d_10_1))
                                                                                ),
                                                                                decode(
                                                                                    gom_e2b_r3_is_null_flavor(d_10_6),
                                                                                    null,
                                                                                    xmlelement("administrativeGenderCode",
                                                                                               xmlattributes('UNK' as "nullFlavor")),
                                                                                    1,
                                                                                    xmlelement("administrativeGenderCode",
                                                                                               xmlattributes(d_10_6 as "nullFlavor"))
                                                                                               ,
                                                                                    xmlelement(
                                                                                        "administrativeGenderCode",
                                                                                       xmlattributes(
                                                                                            d_10_6 as "code",
                                                                                       '1.0.5218' as "codeSystem"
                                                                                        )
                                                                                    )
                                                                                ),
                                                                                decode(
                                                                                    gom_e2b_r3_is_null_flavor(d_10_2_1),
                                                                                    null,
                                                                                    null,
                                                                                    1,
                                                                                    xmlelement("birthTime",
                                                                                               xmlattributes(d_10_2_1 as "nullFlavor"
                                                                                               )),
                                                                                    decode(l_patientprivacy,
                                                                                           1,
                                                                                           xmlelement("birthTime",
                                                                                                      xmlattributes('MSK' as "nullFlavor"
                                                                                                      )),
                                                                                           xmlelement("birthTime",
                                                                                                      xmlattributes(d_10_2_1 as "value"
                                                                                                      )))
                                                                                )
                                                                            )
                                                                    end,

                        /* END associatedPerson */

                                                                    case
                                                                        when d_10_2_2a is not null
                                                                             and d_10_2_2b is not null then
                                                                            xmlelement(
                                                                                "subjectOf2",
                                                                                xmlattributes(
                                                                                    'SBJ' as "typeCode"
                                                                                ),
                                                                                xmlelement(
                                                                                "observation",
                                                                                    xmlattributes(
                                                                                        'OBS' as "classCode",
                                                                                        'EVN' as "moodCode"
                                                                                    ),
                                                                                    xmlelement(
                                                                                        "code",
                                                                                        xmlattributes(
                                                                                            '3' as "code",
                                                                                            '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem"
                                                                                            ,
                                                                                            '2.0' as "codeSystemVersion",
                                                                                            'age' as "displayName"
                                                                                        )
                                                                                    ),
                                                                                    xmlelement(
                                                                                        "value",
                                                                                        xmlattributes(
                                                                                            'PQ' as "xsi:type",
                                                                                            d_10_2_2a as "value",
                                                                                            d_10_2_2b as "unit"
                                                                                        )
                                                                                    )
                                                                                )   
                        /* END observation */
                                                                            )
                                                                    end,
                                                                    case
                                                                        when d_10_3 is not null then      
                      /* END subjectOf2 */
                                                                            xmlelement(
                                                                                "subjectOf2",
                                                                                xmlattributes(
                                                                                    'SBJ' as "typeCode"
                                                                                ),
                                                                                xmlelement(
                                                                                "observation",
                                                                                    xmlattributes(
                                                                                        'OBS' as "classCode",
                                                                                        'EVN' as "moodCode"
                                                                                    ),
                                                                                    xmlelement(
                                                                                        "code",
                                                                                        xmlattributes(
                                                                                            '22' as "code",
                                                                                            '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem"
                                                                                            ,
                                                                                            '2.0' as "codeSystemVersion",
                                                                                            'lastMenstrualPeriodDate' as "displayName"
                                                                                        )
                                                                                    ),
                                                                                    decode(
                                                                                        gom_e2b_r3_is_null_flavor(d_10_3),
                                                                                        null,
                                                                                        null,
                                                                                        1,
                                                                                        xmlelement(
                                                                                            "value",
                                                                                           xmlattributes(
                                                                                                'TS' as "xsi:type",
                                                                                           d_10_3 as "nullFlavor"
                                                                                            )
                                                                                        ),
                                                                                        decode(l_patientprivacy,
                                                                                               1,
                                                                                               xmlelement(
                                                                                            "value",
                                                                                                  xmlattributes(
                                                                                                'TS' as "xsi:type",
                                                                                                  'MSK' as "nullFlavor"
                                                                                            )
                                                                                        ),
                                                                                               xmlelement(
                                                                                            "value",
                                                                                                  xmlattributes(
                                                                                                'TS' as "xsi:type",
                                                                                                  d_10_3 as "value"
                                                                                            )
                                                                                        ))
                                                                                    )
                                                                                )   
                        /* END observation */
                                                                            )
                                                                    end,   
                      /* END subjectOf2 */
                                                                    case
                                                                        when d_10_4 is not null then
                                                                            xmlelement(
                                                                                "subjectOf2",
                                                                                xmlattributes(
                                                                                    'SBJ' as "typeCode"
                                                                                ),
                                                                                xmlelement(
                                                                                "observation",
                                                                                    xmlattributes(
                                                                                        'OBS' as "classCode",
                                                                                        'EVN' as "moodCode"
                                                                                    ),
                                                                                    xmlelement(
                                                                                        "code",
                                                                                        xmlattributes(
                                                                                            '7' as "code",
                                                                                            '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem"
                                                                                            ,
                                                                                            '2.0' as "codeSystemVersion",
                                                                                            'weight' as "displayName"
                                                                                        )
                                                                                    ),
                                                                                    xmlelement(
                                                                                        "value",
                                                                                        xmlattributes(
                                                                                            'PQ' as "xsi:type",
                                                                                            d_10_4 as "value",
                                                                                            'kg' as "unit"
                                                                                        )
                                                                                    )
                                                                                )   
                        /* END observation */
                                                                            )
                                                                    end,   
                      /* END subjectOf2 */
                                                                    case
                                                                        when d_10_5 is not null then
                                                                            xmlelement(
                                                                                "subjectOf2",
                                                                                xmlattributes(
                                                                                    'SBJ' as "typeCode"
                                                                                ),
                                                                                xmlelement(
                                                                                "observation",
                                                                                    xmlattributes(
                                                                                        'OBS' as "classCode",
                                                                                        'EVN' as "moodCode"
                                                                                    ),
                                                                                    xmlelement(
                                                                                        "code",
                                                                                        xmlattributes(
                                                                                            '17' as "code",
                                                                                            '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem"
                                                                                            ,
                                                                                            '2.0' as "codeSystemVersion",
                                                                                            'height' as "displayName"
                                                                                        )
                                                                                    ),
                                                                                    xmlelement(
                                                                                        "value",
                                                                                        xmlattributes(
                                                                                            'PQ' as "xsi:type",
                                                                                            d_10_5 as "value",
                                                                                            'cm' as "unit"
                                                                                        )
                                                                                    )
                                                                                )   
                        /* END observation */
                                                                            )
                                                                    end,   
                      /* END subjectOf2 */   

                      /* --------------------------Medical history (Parent) ------------------------ */
                                                                    case
                                                                        when l_parentmedhistorycount > 0
                                                                             or d_10_7_2 is not null then
                                                                            xmlelement(
                                                                                "subjectOf2",
                                                                                xmlattributes(
                                                                                    'SBJ' as "typeCode"
                                                                                ),
                                                                                xmlelement(
                                                                                "organizer",
                                                                                    xmlattributes(
                                                                                        'CATEGORY' as "classCode",
                                                                                        'EVN' as "moodCode"
                                                                                    ),
                                                                                    xmlelement(
                                                                                        "code",
                                                                                        xmlattributes(
                                                                                            '1' as "code",
                                                                                            '2.16.840.1.113883.3.989.2.1.1.20' as "codeSystem"
                                                                                            ,
                                                                                            '2.0' as "codeSystemVersion",
                                                                                            'relevantMedicalHistoryAndConcurrentConditions'
                                                                                            as "displayName"
                                                                                        )
                                                                                    ),
                                                                                    (
                                                                                        select
                                                                                            xmlagg(xmlelement(
                                                                                                "component",
                                                                                                   xmlattributes(
                                                                                                    'COMP' as "typeCode"
                                                                                                ),
                                                                                                   xmlelement(
                                                                                                "observation",
                                                                                                   xmlattributes(
                                                                                                        'OBS' as "classCode",
                                                                                                   'EVN' as "moodCode"
                                                                                                    ),
                                                                                                   xmlelement(
                                                                                                        "code",
                                                                                                   xmlattributes(
                                                                                                            d_10_7_1_r_1b as "code",
                                                                                                   '2.16.840.1.113883.6.163' as "codeSystem"
                                                                                                   ,
                                                                                                   rpad(d_10_7_1_r_1a, 4, '.0') as "codeSystemVersion"
                                                                                                        )
                                                                                                    ),
                                                                                                   case
                                                                                                       when d_10_7_1_r_2 is not null
                                                                                                            or d_10_7_1_r_4 is not null
                                                                                                            then
                                                                                                                xmlelement(
                                                                                                                    "effectiveTime",
                                                                                                           xmlattributes('IVL_TS' as "xsi:type"
                                                                                                           ),
                                                                                                           decode(
                                                                                                                        gom_e2b_r3_is_null_flavor
                                                                                                                        (d_10_7_1_r_2
                                                                                                                        ),
                                                                                                                        1,
                                                                                                                        xmlelement("low"
                                                                                                                        ,
                                                                                                                                   xmlattributes
                                                                                                                                   (d_10_7_1_r_2
                                                                                                                                   as
                                                                                                                                   "nullFlavor"
                                                                                                                                   ))
                                                                                                                                   ,
                                                                                                                        xmlelement("low"
                                                                                                                        ,
                                                                                                                                   xmlattributes
                                                                                                                                   (d_10_7_1_r_2
                                                                                                                                   as
                                                                                                                                   "value"
                                                                                                                                   ))
                                                                                                                    ),
                                                                                                           decode(
                                                                                                                        gom_e2b_r3_is_null_flavor
                                                                                                                        (d_10_7_1_r_4
                                                                                                                        ),
                                                                                                                        1,
                                                                                                                        xmlelement("high"
                                                                                                                        ,
                                                                                                                                   xmlattributes
                                                                                                                                   (d_10_7_1_r_4
                                                                                                                                   as
                                                                                                                                   "nullFlavor"
                                                                                                                                   ))
                                                                                                                                   ,
                                                                                                                        xmlelement("high"
                                                                                                                        ,
                                                                                                                                   xmlattributes
                                                                                                                                   (d_10_7_1_r_4
                                                                                                                                   as
                                                                                                                                   "value"
                                                                                                                                   ))
                                                                                                                    )
                                                                                                                )
                                                                                                   end,   
                                    /* End effectiveTime*/
                                                                                                   case
                                                                                                       when d_10_7_1_r_5 is not null then
                                                                                                                xmlelement(
                                                                                                                    "outboundRelationship2"
                                                                                                                    ,
                                                                                                           xmlattributes(
                                                                                                                        'COMP' as "typeCode"
                                                                                                                    ),
                                                                                                           xmlelement(
                                                                                                                    "observation",
                                                                                                           xmlattributes(
                                                                                                                            'OBS' as "classCode"
                                                                                                                            ,
                                                                                                           'EVN' as "moodCode"
                                                                                                                        ),
                                                                                                           xmlelement(
                                                                                                                            "code",
                                                                                                           xmlattributes(
                                                                                                                                '10' as
                                                                                                                                "code"
                                                                                                                                ,
                                                                                                           '2.16.840.1.113883.3.989.2.1.1.19'
                                                                                                           as "codeSystem",
                                                                                                           '2.0' as "codeSystemVersion"
                                                                                                           ,
                                                                                                           'comment' as "displayName"
                                                                                                                            )
                                                                                                                        ),
                                                                                                           xmlelement(
                                                                                                                            "value",
                                                                                                           xmlattributes(
                                                                                                                                'ED' as
                                                                                                                                "xsi:type"
                                                                                                                            ),
                                                                                                                            d_10_7_1_r_5
                                                                                                                        )
                                                                                                                    )   
                                         /* End observation */
                                                                                                                )
                                                                                                   end,   
                                    /*  outboundRelationship2 */
                                                                                                   case
                                                                                                       when d_10_7_1_r_3 is not null then
                                                                                                                xmlelement(
                                                                                                                    "inboundRelationship"
                                                                                                                    ,
                                                                                                           xmlattributes(
                                                                                                                        'REFR' as "typeCode"
                                                                                                                    ),
                                                                                                           xmlelement(
                                                                                                                    "observation",
                                                                                                           xmlattributes(
                                                                                                                            'OBS' as "classCode"
                                                                                                                            ,
                                                                                                           'EVN' as "moodCode"
                                                                                                                        ),
                                                                                                           xmlelement(
                                                                                                                            "code",
                                                                                                           xmlattributes(
                                                                                                                                '13' as
                                                                                                                                "code"
                                                                                                                                ,
                                                                                                           '2.16.840.1.113883.3.989.2.1.1.19'
                                                                                                           as "codeSystem",
                                                                                                           '2.0' as "codeSystemVersion"
                                                                                                           ,
                                                                                                           'continuing' as "displayName"
                                                                                                                            )
                                                                                                                        ),
                                                                                                           decode(l_patientprivacy,
                                                                                                                  1,
                                                                                                                  xmlelement(
                                                                                                                            "value",
                                                                                                                  xmlattributes(
                                                                                                                                'MSK'
                                                                                                                                as "nullFlavor"
                                                                                                                                ,
                                                                                                                  'BL' as "xsi:type"
                                                                                                                            )
                                                                                                                        ),
                                                                                                                  gom_e2b_r3_get_bl_element
                                                                                                                  (
                                                                                                                            p_type  => 'BL'
                                                                                                                            ,
                                                                                                                            p_value => d_10_7_1_r_3
                                                                                                                        ))
                                                                                                                    )   
                                        /* End observation */
                                                                                                                )  
                                      /*  outboundRelationship2 */
                                                                                                   end
                                                                                                )   
                                  /* End observation */
                                                                                            )   
                                /* end component */)
                                                                                        from
                                                                                            gom_e2br3_d_10_7_1_r
                                                                                        where
                                                                                                gom_e2br3_d_10_7_1_r.master_id = gom_e2br3_c.master_id
                                                                                            and gom_e2br3_d_10_7_1_r.revision = gom_e2br3_c.revision
                                                                                    ),
                                                                                        case
                                                                                            when d_10_7_2 is not null then
                                                                                                xmlelement(
                                                                                                    "component",
                                                                                                    xmlattributes(
                                                                                                        'COMP' as "typeCode"
                                                                                                    ),
                                                                                                    xmlelement(
                                                                                                    "observation",
                                                                                                        xmlattributes(
                                                                                                            'OBS' as "classCode",
                                                                                                            'EVN' as "moodCode"
                                                                                                        ),
                                                                                                        xmlelement(
                                                                                                            "code",
                                                                                                            xmlattributes(
                                                                                                                '18' as "code",
                                                                                                                '2.16.840.1.113883.3.989.2.1.1.19'
                                                                                                                as "codeSystem",
                                                                                                                '2.0' as "codeSystemVersion"
                                                                                                                ,
                                                                                                                'historyAndConcurrentConditionText'
                                                                                                                as "displayName"
                                                                                                            )
                                                                                                        ),
                                                                                                        xmlelement(
                                                                                                            "value",
                                                                                                            xmlattributes(
                                                                                                                'ED' as "xsi:type"
                                                                                                            ),
                                                                                                            d_10_7_2
                                                                                                        )
                                                                                                    )   
                            /* End observation */
                                                                                                )
                                                                                        end  
                          /* End component */
                                                                                )   
                        /* End organizer */
                                                                            )
                                                                    end,   
                      /* End subjectOf2 */   

                      /* --------------------------Parent Drug history ------------------------ */
                                                                    case
                                                                        when l_parentdrughistcount > 0 then
                                                                            xmlelement(
                                                                                "subjectOf2",
                                                                                xmlattributes(
                                                                                    'SBJ' as "typeCode"
                                                                                ),
                                                                                xmlelement(
                                                                                "organizer",
                                                                                    xmlattributes(
                                                                                        'CATEGORY' as "classCode",
                                                                                        'EVN' as "moodCode"
                                                                                    ),
                                                                                    xmlelement(
                                                                                        "code",
                                                                                        xmlattributes(
                                                                                            '2' as "code",
                                                                                            '2.16.840.1.113883.3.989.2.1.1.20' as "codeSystem"
                                                                                            ,
                                                                                            '2.0' as "codeSystemVersion",
                                                                                            'drugHistory' as "displayName"
                                                                                        )
                                                                                    ),
                                                                                    (
                                                                                        select
                                                                                            xmlagg(xmlelement(
                                                                                                "component",
                                                                                                   xmlattributes(
                                                                                                    'COMP' as "typeCode"
                                                                                                ),
                                                                                                   xmlelement(
                                                                                                "substanceAdministration",
                                                                                                   xmlattributes(
                                                                                                        'SBADM' as "classCode",
                                                                                                   'EVN' as "moodCode"
                                                                                                    ),
                                                                                                   case
                                                                                                       when d_10_8_r_4 is not null
                                                                                                            or d_10_8_r_5 is not null
                                                                                                            then
                                                                                                                xmlelement(
                                                                                                                    "effectiveTime",
                                                                                                           xmlattributes(
                                                                                                                        'IVL_TS' as "xsi:type"
                                                                                                                    ),
                                                                                                           case
                                                                                                               when d_10_8_r_4 is not
                                                                                                               null then
                                                                                                                                decode
                                                                                                                                (
                                                                                                                                    gom_e2b_r3_is_null_flavor
                                                                                                                                    (
                                                                                                                                    d_10_8_r_4
                                                                                                                                    )
                                                                                                                                    ,
                                                                                                                                    null
                                                                                                                                    ,
                                                                                                                                    null
                                                                                                                                    ,
                                                                                                                                    1
                                                                                                                                    ,
                                                                                                                                    xmlelement
                                                                                                                                    (
                                                                                                                                    "low"
                                                                                                                                    ,
                                                                                                                                               xmlattributes
                                                                                                                                               (
                                                                                                                                               d_10_8_r_4
                                                                                                                                               as
                                                                                                                                               "nullFlavor"
                                                                                                                                               )
                                                                                                                                               )
                                                                                                                                               ,
                                                                                                                                    decode
                                                                                                                                    (
                                                                                                                                    l_patientprivacy
                                                                                                                                    ,
                                                                                                                                           1
                                                                                                                                           ,
                                                                                                                                           xmlelement
                                                                                                                                           (
                                                                                                                                           "low"
                                                                                                                                           ,
                                                                                                                                                      xmlattributes
                                                                                                                                                      (
                                                                                                                                                      'MSK'
                                                                                                                                                      as
                                                                                                                                                      "nullFlavor"
                                                                                                                                                      )
                                                                                                                                                      )
                                                                                                                                                      ,
                                                                                                                                           xmlelement
                                                                                                                                           (
                                                                                                                                           "low"
                                                                                                                                           ,
                                                                                                                                                      xmlattributes
                                                                                                                                                      (
                                                                                                                                                      d_10_8_r_4
                                                                                                                                                      as
                                                                                                                                                      "value"
                                                                                                                                                      )
                                                                                                                                                      )
                                                                                                                                                      )
                                                                                                                                )
                                                                                                           end,
                                                                                                           case
                                                                                                               when d_10_8_r_5 is not
                                                                                                               null then
                                                                                                                                decode
                                                                                                                                (
                                                                                                                                    gom_e2b_r3_is_null_flavor
                                                                                                                                    (
                                                                                                                                    d_10_8_r_5
                                                                                                                                    )
                                                                                                                                    ,
                                                                                                                                    null
                                                                                                                                    ,
                                                                                                                                    null
                                                                                                                                    ,
                                                                                                                                    1
                                                                                                                                    ,
                                                                                                                                    xmlelement
                                                                                                                                    (
                                                                                                                                    "high"
                                                                                                                                    ,
                                                                                                                                               xmlattributes
                                                                                                                                               (
                                                                                                                                               d_10_8_r_5
                                                                                                                                               as
                                                                                                                                               "nullFlavor"
                                                                                                                                               )
                                                                                                                                               )
                                                                                                                                               ,
                                                                                                                                    decode
                                                                                                                                    (
                                                                                                                                    l_patientprivacy
                                                                                                                                    ,
                                                                                                                                           1
                                                                                                                                           ,
                                                                                                                                           xmlelement
                                                                                                                                           (
                                                                                                                                           "high"
                                                                                                                                           ,
                                                                                                                                                      xmlattributes
                                                                                                                                                      (
                                                                                                                                                      'MSK'
                                                                                                                                                      as
                                                                                                                                                      "nullFlavor"
                                                                                                                                                      )
                                                                                                                                                      )
                                                                                                                                                      ,
                                                                                                                                           xmlelement
                                                                                                                                           (
                                                                                                                                           "high"
                                                                                                                                           ,
                                                                                                                                                      xmlattributes
                                                                                                                                                      (
                                                                                                                                                      d_10_8_r_5
                                                                                                                                                      as
                                                                                                                                                      "value"
                                                                                                                                                      )
                                                                                                                                                      )
                                                                                                                                                      )
                                                                                                                                )
                                                                                                           end
                                                                                                                )
                                                                                                   end,   

                                    /* End effectiveTime*/
                                                                                                   xmlelement(
                                                                                                        "consumable",
                                                                                                   xmlattributes(
                                                                                                            'CSM' as "typeCode"
                                                                                                        ),
                                                                                                   xmlelement(
                                                                                                        "instanceOfKind",
                                                                                                   xmlattributes(
                                                                                                                'INST' as "classCode"
                                                                                                            ),
                                                                                                   xmlelement(
                                                                                                        "kindOfProduct",
                                                                                                   xmlattributes(
                                                                                                                    'MMAT' as "classCode"
                                                                                                                    ,
                                                                                                   'KIND' as "determinerCode"
                                                                                                                ), 
                                          --We don't want to send out Internal MPIDs
                                          /* XMLELEMENT(   
                                            "code",   
                                            XMLATTRIBUTES(   
                                             D_10_8_r_2b AS "code",   
                                              'TBD-MPID' AS "codeSystem",   
                                              D_10_8_r_2a AS "codeSystemVersion"   
                                            )   
                                          ), */
                                                                                                   xmlelement(
                                                                                                        "name",
                                                                                                        d_10_8_r_1
                                                                                                                )
                                                                                                            )   
                                       /* kindOfProduct */
                                                                                                        )   
                                      /* End instanceOfKind */
                                                                                                    ),   

                                    /* End consumable */
                                                                                                   case
                                                                                                       when d_10_8_r_6b is not null then
                                                                                                                xmlelement(
                                                                                                                    "outboundRelationship2"
                                                                                                                    ,
                                                                                                           xmlattributes(
                                                                                                                        'RSON' as "typeCode"
                                                                                                                    ),
                                                                                                           xmlelement(
                                                                                                                    "observation",
                                                                                                           xmlattributes(
                                                                                                                            'OBS' as "classCode"
                                                                                                                            ,
                                                                                                           'EVN' as "moodCode"
                                                                                                                        ),
                                                                                                           xmlelement(
                                                                                                                            "code",
                                                                                                           xmlattributes(
                                                                                                                                '19' as
                                                                                                                                "code"
                                                                                                                                ,
                                                                                                           '2.16.840.1.113883.3.989.2.1.1.19'
                                                                                                           as "codeSystem",
                                                                                                           '2.0' as "codeSystemVersion"
                                                                                                           ,
                                                                                                           'indication' as "displayName"
                                                                                                                            )
                                                                                                                        ),
                                                                                                           xmlelement(
                                                                                                                            "value",
                                                                                                           xmlattributes(
                                                                                                                                'CE' as
                                                                                                                                "xsi:type"
                                                                                                                                ,
                                                                                                           d_10_8_r_6b as "code",
                                                                                                           '2.16.840.1.113883.6.163' as
                                                                                                           "codeSystem",
                                                                                                           rpad(d_10_8_r_6a, 4, '.0')
                                                                                                           as "codeSystemVersion"
                                                                                                                            )
                                                                                                                        )
                                                                                                                    )   
                                      /* End observation */
                                                                                                                )
                                                                                                   end,   
                                    /*  outboundRelationship2 */
                                                                                                   case
                                                                                                       when d_10_8_r_7b is not null then
                                                                                                                xmlelement(
                                                                                                                    "outboundRelationship2"
                                                                                                                    ,
                                                                                                           xmlattributes(
                                                                                                                        'CAUS' as "typeCode"
                                                                                                                    ),
                                                                                                           xmlelement(
                                                                                                                    "observation",
                                                                                                           xmlattributes(
                                                                                                                            'OBS' as "classCode"
                                                                                                                            ,
                                                                                                           'EVN' as "moodCode"
                                                                                                                        ),
                                                                                                           xmlelement(
                                                                                                                            "code",
                                                                                                           xmlattributes(
                                                                                                                                '29' as
                                                                                                                                "code"
                                                                                                                                ,
                                                                                                           '2.16.840.1.113883.3.989.2.1.1.19'
                                                                                                           as "codeSystem",
                                                                                                           '2.0' as "codeSystemVersion"
                                                                                                           ,
                                                                                                           'reaction' as "displayName"
                                                                                                                            )
                                                                                                                        ),
                                                                                                           xmlelement(
                                                                                                                            "value",
                                                                                                           xmlattributes(
                                                                                                                                'CE' as
                                                                                                                                "xsi:type"
                                                                                                                                ,
                                                                                                           d_10_8_r_7b as "code",
                                                                                                           '2.16.840.1.113883.6.163' as
                                                                                                           "codeSystem",
                                                                                                           rpad(d_10_8_r_7a, 4, '.0')
                                                                                                           as "codeSystemVersion"
                                                                                                                            )
                                                                                                                        )
                                                                                                                    )   
                                      /* End observation */
                                                                                                                )
                                                                                                   end
                                    /*  outboundRelationship2 */
                                                                                                )   
                                  /* End substanceAdministration*/
                                                                                            )   
                                /* end component */)
                                                                                        from
                                                                                            gom_e2br3_d_10_8_r
                                                                                        where
                                                                                                gom_e2br3_d_10_8_r.master_id = gom_e2br3_c.master_id
                                                                                            and gom_e2br3_d_10_8_r.revision = gom_e2br3_c.revision
                                                                                    )
                                                                                )   
                        /* End organizer */
                                                                            )
                                                                    end  
                      /* End subjectOf2 */
                                                            )
                                                    end  
                      /* END role PARENT */
                                            ),   
                    /* End player1 */   
                    /* --------------------------Study information ------------------------ */
                                                case
                                                    when c_5_3 is not null
                                                         or c_5_2 is not null then
                                                        xmlelement(
                                                            "subjectOf1",
                                                            xmlattributes(
                                                                'SBJ' as "typeCode"
                                                            ),
                                                            xmlelement(
                                                            "researchStudy",
                                                                xmlattributes(
                                                                    'CLNTRL' as "classCode",
                                                                    'EVN' as "moodCode"
                                                                ),
                                                                decode(
                                                                    gom_e2b_r3_is_null_flavor(c_5_3),
                                                                    null,
                                                                    null,
                                                                    1,
                                                                    xmlelement(
                                                                        "id",
                                                                       xmlattributes(
                                                                            c_5_3 as "nullFlavor",
                                                                       '2.16.840.1.113883.3.989.2.1.3.5' as "root"
                                                                        )
                                                                    ),
                                                                    xmlelement(
                                                                        "id",
                                                                       xmlattributes(
                                                                            c_5_3 as "extension",
                                                                       '2.16.840.1.113883.3.989.2.1.3.5' as "root"
                                                                        )
                                                                    )
                                                                ),
                                                                xmlelement(
                                                                    "code",
                                                                    xmlattributes(
                                                                        c_5_4 as "code",
                                                                        '2.16.840.1.113883.3.989.2.1.1.8' as "codeSystem",
                                                                        '2.0' as "codeSystemVersion"
                                                                    )
                                                                ),
                                                                decode(
                                                                    gom_e2b_r3_is_null_flavor(c_5_2),
                                                                    1,
                                                                    xmlelement("title",
                                                                               xmlattributes(c_5_2 as nullflavor)),
                                                                    xmlelement("title", c_5_2)
                                                                ),
                                                                (
                                                                    select
                                                                        xmlagg(xmlelement(
                                                                            "authorization",
                                                                               xmlattributes(
                                                                                'AUTH' as "typeCode"
                                                                            ),
                                                                               xmlelement(
                                                                            "studyRegistration",
                                                                               xmlattributes(
                                                                                    'ACT' as "classCode",
                                                                               'EVN' as "moodCode"
                                                                                ),
                                                                               decode(
                                                                                    gom_e2b_r3_is_null_flavor(c_5_1_r_1),
                                                                                    1,
                                                                                    xmlelement(
                                                                                        "id",
                                                                                      xmlattributes(
                                                                                            c_5_1_r_1 as "nullFlavor",
                                                                                      '2.16.840.1.113883.3.989.2.1.3.6' as "root"
                                                                                        )
                                                                                    ),
                                                                                    xmlelement(
                                                                                        "id",
                                                                                      xmlattributes(
                                                                                            c_5_1_r_1 as "extension",
                                                                                      '2.16.840.1.113883.3.989.2.1.3.6' as "root"
                                                                                        )
                                                                                    )
                                                                                ),
                                                                               xmlelement(
                                                                                    "author",
                                                                               xmlattributes(
                                                                                        'AUT' as "typeCode"
                                                                                    ),
                                                                               xmlelement(
                                                                                    "territorialAuthority",
                                                                               xmlattributes(
                                                                                            'TERR' as "classCode"
                                                                                        ),
                                                                               xmlelement(
                                                                                    "governingPlace",
                                                                               xmlattributes(
                                                                                                'COUNTRY' as "classCode",
                                                                               'INSTANCE' as "determinerCode"
                                                                                            ),
                                                                               decode(
                                                                                                gom_e2b_r3_is_null_flavor(c_5_1_r_2),
                                                                                                1,
                                                                                                xmlelement(
                                                                                                              "code",
                                                                                                xmlattributes(
                                                                                                                  c_5_1_r_2 as "nullFlavor"
                                                                                                                  ,
                                                                                                '1.0.3166.1.2.2' as "codeSystem"
                                                                                                              )
                                                                                                          ),
                                                                                                xmlelement(
                                                                                                              "code",
                                                                                                xmlattributes(
                                                                                                                  c_5_1_r_2 as "code"
                                                                                                                  ,
                                                                                                '1.0.3166.1.2.2' as "codeSystem"
                                                                                                              )
                                                                                                          )
                                                                                            )
                                                                                        )   
                                      /* End governingPlace */
                                                                                    )   
                                    /* End territorialAuthority */
                                                                                )   
                                  /* End author */
                                                                            )   

                                /* End studyRegistration */
                                                                        )   
                              /* End authorization*/)
                                                                    from
                                                                        gom_e2br3_c_5_1_r
                                                                    where
                                                                            gom_e2br3_c_5_1_r.master_id = gom_e2br3_c.master_id
                                                                        and gom_e2br3_c_5_1_r.revision = gom_e2br3_c.revision
                                                                        and nvl(c_5_1_r_3, 1) not in(8, 10, 11, 12) --Include in normal block if not set on import
                                                                ),   
                        /*FDA.C.5.5a, FDA.C.5.5b, FDA.C.5.6.r*/
                                                                (
                                                                    select
                                                                        xmlagg(xmlelement(
                                                                            "authorization",
                                                                               xmlattributes(
                                                                                'AUTH' as "typeCode"
                                                                            ),
                                                                               xmlelement(
                                                                            "studyRegistration",
                                                                               xmlattributes(
                                                                                    'ACT' as "classCode",
                                                                               'EVN' as "moodCode"
                                                                                ),
                                                                               decode(
                                                                                    gom_e2b_r3_is_null_flavor(c_5_1_r_1),
                                                                                    1,
                                                                                    xmlelement(
                                                                                        "id",
                                                                                      xmlattributes(
                                                                                            c_5_1_r_1 as "nullFlavor",
                                                                                      decode(c_5_1_r_3, 11, '2.16.840.1.113883.3.989.5.1.2.2.1.2.2'
                                                                                      , 12, '2.16.840.1.113883.3.989.5.1.2.2.1.2.3',
                                                                                             '2.16.840.1.113883.3.989.5.1.2.2.1.2.1')
                                                                                             as "root"
                                                                                        ),
                                                                                      xmlelement(
                                                                                        "id",
                                                                                      xmlattributes(
                                                                                                c_5_1_r_1 as "extension",
                                                                                      decode(c_5_1_r_3, 11, '2.16.840.1.113883.3.989.5.1.2.2.1.2.2'
                                                                                      , 12, '2.16.840.1.113883.3.989.5.1.2.2.1.2.3',
                                                                                             '2.16.840.1.113883.3.989.5.1.2.2.1.2.1')
                                                                                             as "root"
                                                                                            )
                                                                                        )
                                                                                    )
                                 /* End studyRegistration */
                                                                                )   
                                 /* End authorization*/
                                                                            )
                                                                        ))
                                                                    from
                                                                        gom_e2br3_c_5_1_r
                                                                    where
                                                                            gom_e2br3_c_5_1_r.master_id = gom_e2br3_c.master_id
                                                                        and gom_e2br3_c_5_1_r.revision = gom_e2br3_c.revision
                                                                        and c_5_1_r_3 in(8, 10, 11, 12)
                                                                )
                                                            )   
                      /* End researchStudy */
                                                        )
                                                end,
                    /* end subjectOf1 */   
                    /* --------------------------Patient information ------------------------ */
                    /* FDA specific block */
                    /* FDA patient race */
                                            (
                                                select
                                                    xmlagg(xmlelement(
                                                        "subjectOf2",
                                                           xmlattributes(
                                                            'SBJ' as "typeCode"
                                                        ),
                                                           xmlelement(
                                                        "observation",
                                                           xmlattributes(
                                                                'OBS' as "classCode",
                                                           'EVN' as "moodCode"
                                                            ),
                                                           xmlelement(
                                                                "code",
                                                           xmlattributes(
                                                                    'C17049' as "code",
                                                           'Race' as "displayName",
                                                           '2.16.840.1.113883.3.26.1.1' as "codeSystem"
                                                                )
                                                            ),
                                                           case
                                                                    when gom_e2b_r3_is_null_flavor(b) = 1 then --check if value is NF or Non FDA code
                                                                        xmlelement(
                                                                            "value",
                                                                   xmlattributes(
                                                                                'CE' as "xsi:type",
                                                                   nvl(b, 'UNK') as "nullFlavor",
                                                                   '2.16.840.1.113883.3.26.1.1' as "codeSystem"
                                                                            )
                                                                        )
                                                                    when c is not null then   --don't include Non FDA code
                                                                        xmlelement(
                                                                            "value",
                                                                   xmlattributes(
                                                                                'CE' as "xsi:type",
                                                                   c as "code",
                                                                   '2.16.840.1.113883.3.26.1.1' as "codeSystem"
                                                                            )
                                                                        )
                                                           end
                                                        )
                                                    ))
                                                from
                                                    (
                                                        select
                                                            to_char(lv_numval1) b,
                                                            lv_charval2         c
                                                        from
                                                            gom_lv
                                                        where
                                                            lv_refid = 104824
                                                        union all
                                                        select
                                                            lv_charval1 b,
                                                            null        c
                                                        from
                                                            gom_lv
                                                        where
                                                                lv_refid = 115081
                                                            and lv_charval1 not in('NI')
                                                    )
                                                where
                                                    b in(
                                                        select
                                                            regexp_substr(patient_race, '[^:]+', 1, level)
                                                        from
                                                            dual
                                                        connect by
                                                            regexp_substr(patient_race, '[^:]+', 1, level) is not null
                                                    )
                                            ),
                    /*FDA Patient ethnicity*/
                                            (
                                                select
                                                    (xmlelement(
                                                        "subjectOf2",
                                                        xmlattributes(
                                                            'SBJ' as "typeCode"
                                                        ),
                                                        xmlelement(
                                                        "observation",
                                                            xmlattributes(
                                                                'OBS' as "classCode",
                                                                'EVN' as "moodCode"
                                                            ),
                                                            xmlelement(
                                                                "code",
                                                                xmlattributes(
                                                                    'C16564' as "code",
                                                                    'Ethnic Group' as "displayName",
                                                                    '2.16.840.1.113883.3.26.1.1' as "codeSystem"
                                                                )
                                                            ),
                                                                case
                                                                    when gom_e2b_r3_is_null_flavor(b) = 1
                                                                         or c is null then --check if value is NF or Non FDA code
                                                                        xmlelement(
                                                                            "value",
                                                                            xmlattributes(
                                                                                'CE' as "xsi:type",
                                                                                nvl(patientethnicity, 'UNK') as "nullFlavor",
                                                                                '2.16.840.1.113883.3.26.1.1' as "codeSystem"
                                                                            )
                                                                        )
                                                                    else
                                                                        xmlelement(
                                                                            "value",
                                                                            xmlattributes(
                                                                                'CE' as "xsi:type",
                                                                                c as "code",
                                                                                '2.16.840.1.113883.3.26.1.1' as "codeSystem"
                                                                            )
                                                                        )
                                                                end
                                                        )
                                                    ))
                                                from
                                                    (
                                                        select
                                                            to_char(lv_numval1) b,
                                                            lv_charval2         c
                                                        from
                                                            gom_lv
                                                        where
                                                            lv_refid = 192
                                                        union all
                                                        select
                                                            lv_charval1 b,
                                                            null        c
                                                        from
                                                            gom_lv
                                                        where
                                                                lv_refid = 115081
                                                            and lv_charval1 not in('OTH')
                                                    )
                                                where
                                                    b = patientethnicity
                                            ),
                                                case
                                                    when d_2_2a is not null
                                                         and d_2_2b is not null then
                                                        xmlelement(
                                                            "subjectOf2",
                                                            xmlattributes(
                                                                'SBJ' as "typeCode"
                                                            ),
                                                            xmlelement(
                                                            "observation",
                                                                xmlattributes(
                                                                    'OBS' as "classCode",
                                                                    'EVN' as "moodCode"
                                                                ),
                                                                xmlelement(
                                                                    "code",
                                                                    xmlattributes(
                                                                        '3' as "code",
                                                                        '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                                        '2.0' as "codeSystemVersion",
                                                                        'age' as "displayName"
                                                                    )
                                                                ),
                                                                    case
                                                                        when d_2_2a is not null then
                                                                            xmlelement(
                                                                                "value",
                                                                                xmlattributes(
                                                                                    'PQ' as "xsi:type",
                                                                                    d_2_2a as "value",
                                                                                    d_2_2b as "unit"
                                                                                )
                                                                            )
                                                                    end
                                                            )   

                      /* End of observation */
                                                        )
                                                end,   
                    /* End of subjectOf2 */
                                                case
                                                    when d_2_2_1a is not null then
                                                        xmlelement(
                                                            "subjectOf2",
                                                            xmlattributes(
                                                                'SBJ' as "typeCode"
                                                            ),
                                                            xmlelement(
                                                            "observation",
                                                                xmlattributes(
                                                                    'OBS' as "classCode",
                                                                    'EVN' as "moodCode"
                                                                ),
                                                                xmlelement(
                                                                    "code",
                                                                    xmlattributes(
                                                                        '16' as "code",
                                                                        '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                                        '2.0' as "codeSystemVersion",
                                                                        'gestationPeriod' as "displayName"
                                                                    )
                                                                ),
                                                                xmlelement(
                                                                    "value",
                                                                    xmlattributes(
                                                                        'PQ' as "xsi:type",
                                                                        d_2_2_1a as "value",
                                                                        d_2_2_1b as "unit"
                                                                    )
                                                                )
                                                            )   
                      /* End of observation */
                                                        )
                                                end,   
                    /* End of subjectOf2 */
                                                case
                                                    when d_2_3 is not null then
                                                        xmlelement(
                                                            "subjectOf2",
                                                            xmlattributes(
                                                                'SBJ' as "typeCode"
                                                            ),
                                                            xmlelement(
                                                            "observation",
                                                                xmlattributes(
                                                                    'OBS' as "classCode",
                                                                    'EVN' as "moodCode"
                                                                ),
                                                                xmlelement(
                                                                    "code",
                                                                    xmlattributes(
                                                                        '4' as "code",
                                                                        '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                                        '2.0' as "codeSystemVersion",
                                                                        'ageGroup' as "displayName"
                                                                    )
                                                                ),
                                                                xmlelement(
                                                                    "value",
                                                                    xmlattributes(
                                                                        'CE' as "xsi:type",
                                                                        d_2_3 as "code",
                                                                        '2.16.840.1.113883.3.989.2.1.1.9' as "codeSystem",
                                                                        '2.0' as "codeSystemVersion"
                                                                    )
                                                                )
                                                            )   
                      /* End of observation */
                                                        )
                                                end,   
                    /* End of subjectOf2 */
                                                case
                                                    when d_3 is not null then
                                                        xmlelement(
                                                            "subjectOf2",
                                                            xmlattributes(
                                                                'SBJ' as "typeCode"
                                                            ),
                                                            xmlelement(
                                                            "observation",
                                                                xmlattributes(
                                                                    'OBS' as "classCode",
                                                                    'EVN' as "moodCode"
                                                                ),
                                                                xmlelement(
                                                                    "code",
                                                                    xmlattributes(
                                                                        '7' as "code",
                                                                        '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                                        '2.0' as "codeSystemVersion",
                                                                        'bodyWeight' as "displayName"
                                                                    )
                                                                ),
                                                                xmlelement(
                                                                    "value",
                                                                    xmlattributes(
                                                                        'PQ' as "xsi:type",
                                                                        d_3 as "value",
                                                                        'kg' as "unit"
                                                                    )
                                                                )
                                                            )   
                      /* End of observation */
                                                        )
                                                end,   
                    /* End of subjectOf2 */
                                                case
                                                    when d_4 is not null then
                                                        xmlelement(
                                                            "subjectOf2",
                                                            xmlattributes(
                                                                'SBJ' as "typeCode"
                                                            ),
                                                            xmlelement(
                                                            "observation",
                                                                xmlattributes(
                                                                    'OBS' as "classCode",
                                                                    'EVN' as "moodCode"
                                                                ),
                                                                xmlelement(
                                                                    "code",
                                                                    xmlattributes(
                                                                        '17' as "code",
                                                                        '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                                        '2.0' as "codeSystemVersion",
                                                                        'height' as "displayName"
                                                                    )
                                                                ),
                                                                xmlelement(
                                                                    "value",
                                                                    xmlattributes(
                                                                        'PQ' as "xsi:type",
                                                                        d_4 as "value",
                                                                        'cm' as "unit"
                                                                    )
                                                                )
                                                            )   
                      /* End of observation */
                                                        )
                                                end,   
                    /* End of subjectOf2 */
                                                case
                                                    when d_6 is not null then
                                                        xmlelement(
                                                            "subjectOf2",
                                                            xmlattributes(
                                                                'SBJ' as "typeCode"
                                                            ),
                                                            xmlelement(
                                                            "observation",
                                                                xmlattributes(
                                                                    'OBS' as "classCode",
                                                                    'EVN' as "moodCode"
                                                                ),
                                                                xmlelement(
                                                                    "code",
                                                                    xmlattributes(
                                                                        '22' as "code",
                                                                        '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                                        '2.0' as "codeSystemVersion",
                                                                        'lastMenstrualPeriodDate' as "displayName"
                                                                    )
                                                                ),
                                                                decode(
                                                                    gom_e2b_r3_is_null_flavor(d_6),
                                                                    null,
                                                                    null,
                                                                    1,
                                                                    xmlelement(
                                                                        "value",
                                                                       xmlattributes(
                                                                            'TS' as "xsi:type",
                                                                       d_6 as "nullFlavor"
                                                                        )
                                                                    ),
                                                                    xmlelement(
                                                                        "value",
                                                                       xmlattributes(
                                                                            'TS' as "xsi:type",
                                                                       d_6 as "value"
                                                                        )
                                                                    )
                                                                )
                                                            )   
                      /* End of observation */
                                                        )
                                                end,   
                    /* End of subjectOf2 */   
                    /* -------------------------- Medical history  ------------------------ */
                                            xmlelement(
                                                "subjectOf2",
                                                xmlattributes(
                                                    'SBJ' as "typeCode"
                                                ),
                                                xmlelement(
                                                "organizer",
                                                    xmlattributes(
                                                        'CATEGORY' as "classCode",
                                                        'EVN' as "moodCode"
                                                    ),
                                                    xmlelement(
                                                        "code",
                                                        xmlattributes(
                                                            '1' as "code",
                                                            '2.16.840.1.113883.3.989.2.1.1.20' as "codeSystem",
                                                            '2.0' as "codeSystemVersion",
                                                            'relevantMedicalHistoryAndConcurrentConditions' as "displayName"
                                                        )
                                                    ),
                                                    (
                                                        select
                                                            xmlagg(xmlelement(
                                                                "component",
                                                                   xmlattributes(
                                                                    'COMP' as "typeCode"
                                                                ),
                                                                   xmlelement(
                                                                "observation",
                                                                   xmlattributes(
                                                                        'OBS' as "classCode",
                                                                   'EVN' as "moodCode"
                                                                    ),
                                                                   xmlelement(
                                                                        "code",
                                                                   xmlattributes(
                                                                            d_7_1_r_1b as "code",
                                                                   '2.16.840.1.113883.6.163' as "codeSystem",
                                                                   rpad(d_7_1_r_1a, 4, '.0') as "codeSystemVersion"
                                                                        )
                                                                    ),
                                                                   case
                                                                       when d_7_1_r_2 is not null
                                                                            or d_7_1_r_4 is not null then
                                                                                xmlelement(
                                                                                    "effectiveTime",
                                                                           xmlattributes(
                                                                                        'IVL_TS' as "xsi:type"
                                                                                    ),
                                                                           case
                                                                               when d_7_1_r_2 is not null then
                                                                                                decode(
                                                                                                    gom_e2b_r3_is_null_flavor(d_7_1_r_2
                                                                                                    ),
                                                                                                    null,
                                                                                                    null,
                                                                                                    1,
                                                                                                    xmlelement("low",
                                                                                                               xmlattributes(d_7_1_r_2
                                                                                                               as "nullFlavor")),
                                                                                                    xmlelement("low",
                                                                                                               xmlattributes(d_7_1_r_2
                                                                                                               as "value"))
                                                                                                )
                                                                           end,
                                                                           case
                                                                               when d_7_1_r_4 is not null then
                                                                                                decode(
                                                                                                    gom_e2b_r3_is_null_flavor(d_7_1_r_4
                                                                                                    ),
                                                                                                    null,
                                                                                                    null,
                                                                                                    1,
                                                                                                    xmlelement("high",
                                                                                                               xmlattributes(d_7_1_r_4
                                                                                                               as "nullFlavor")),
                                                                                                    xmlelement("high",
                                                                                                               xmlattributes(d_7_1_r_4
                                                                                                               as "value"))
                                                                                                )
                                                                           end
                                                                                )
                                                                   end,   
                                  /* End effectiveTime*/
                                                                   xmlelement(
                                                                        "outboundRelationship2",
                                                                   xmlattributes(
                                                                            'COMP' as "typeCode"
                                                                        ),
                                                                   xmlelement(
                                                                        "observation",
                                                                   xmlattributes(
                                                                                'OBS' as "classCode",
                                                                   'EVN' as "moodCode"
                                                                            ),
                                                                   xmlelement(
                                                                                "code",
                                                                   xmlattributes(
                                                                                    '10' as "code",
                                                                   '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                                   '2.0' as "codeSystemVersion",
                                                                   'comment' as "displayName"
                                                                                )
                                                                            ),
                                                                   case
                                                                       when d_7_1_r_5 is not null then
                                                                                        xmlelement(
                                                                                            "value",
                                                                           xmlattributes(
                                                                                                'ED' as "xsi:type"
                                                                                            ),
                                                                                            d_7_1_r_5
                                                                                        )
                                                                   end
                                                                        )   
                                    /* End observation */
                                                                    ),   
                                  /*  end outboundRelationship2 */
                                                                   case
                                                                       when d_7_1_r_6 = 'true' then
                                                                                xmlelement(
                                                                                    "outboundRelationship2",
                                                                           xmlattributes(
                                                                                        'EXPL' as "typeCode"
                                                                                    ),
                                                                           xmlelement(
                                                                                    "observation",
                                                                           xmlattributes(
                                                                                            'OBS' as "classCode",
                                                                           'EVN' as "moodCode"
                                                                                        ),
                                                                           xmlelement(
                                                                                            "code",
                                                                           xmlattributes(
                                                                                                '38' as "code",
                                                                           '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                                           '2.0' as "codeSystemVersion",
                                                                           'familyHistory' as "displayName"
                                                                                            )
                                                                                        ),
                                                                           gom_e2b_r3_get_bl_element(
                                                                                            p_type  => 'BL',
                                                                                            p_value => 'true'
                                                                                        ) -- Only shown if value is 1 in HALO (false is not allowed here)  
                                                                                    )   
                                    /* End observation */
                                                                                )
                                                                   end,  
                                  /*  end outboundRelationship2 */
                                                                   case
                                                                       when d_7_1_r_3 is not null then
                                                                                xmlelement(
                                                                                    "inboundRelationship",
                                                                           xmlattributes(
                                                                                        'REFR' as "typeCode"
                                                                                    ),
                                                                           xmlelement(
                                                                                    "observation",
                                                                           xmlattributes(
                                                                                            'OBS' as "classCode",
                                                                           'EVN' as "moodCode"
                                                                                        ),
                                                                           xmlelement(
                                                                                            "code",
                                                                           xmlattributes(
                                                                                                '13' as "code",
                                                                           '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                                           '2.0' as "codeSystemVersion",
                                                                           'continuing' as "displayName"
                                                                                            )
                                                                                        ),
                                                                           gom_e2b_r3_get_bl_element(
                                                                                            p_type  => 'BL',
                                                                                            p_value => d_7_1_r_3
                                                                                        )
                                                                                    )   
                                    /* End observation */
                                                                                )
                                                                   end
                                  /*  End inboundRelationship */
                                                                )   
                                /* End observation */
                                                            )   
                              /* End component*/)
                                                        from
                                                            gom_e2br3_d_7_1_r
                                                        where
                                                                gom_e2br3_d_7_1_r.master_id = gom_e2br3_c.master_id
                                                            and gom_e2br3_d_7_1_r.revision = gom_e2br3_c.revision
                                                    ),   

                        /* Show is D_7_2 is populated - or if med. hist is empty (if so, hardcode the unk nullflavor) */
                                                        case
                                                            when d_7_2 is not null
                                                                 or l_medhistorycount = 0 then
                                                                xmlelement(
                                                                    "component",
                                                                    xmlattributes(
                                                                        'COMP' as "typeCode"
                                                                    ),
                                                                    xmlelement(
                                                                    "observation",
                                                                        xmlattributes(
                                                                            'OBS' as "classCode",
                                                                            'EVN' as "moodCode"
                                                                        ),
                                                                        xmlelement(
                                                                            "code",
                                                                            xmlattributes(
                                                                                '18' as "code",
                                                                                '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                                                '2.0' as "codeSystemVersion",
                                                                                'historyAndConcurrentConditionText' as "displayName"
                                                                            )
                                                                        ),
                                                                            case
                                                                                when d_7_2 is not null then
                                                                                    xmlelement(
                                                                                        "value",
                                                                                        xmlattributes(
                                                                                            'ED' as "xsi:type"
                                                                                        ),
                                                                                        d_7_2
                                                                                    )
                                                                                else
                                                                                    xmlelement(
                                                                                        "value",
                                                                                        xmlattributes(
                                                                                            'ED' as "xsi:type",
                                                                                            'UNK' as "nullFlavor"
                                                                                        )
                                                                                    )
                                                                            end
                                                                    )   
                          /* End observation */
                                                                )
                                                        end,   
                        /* End component */
                                                        case
                                                            when d_7_3 is not null then
                                                                xmlelement(
                                                                    "component",
                                                                    xmlattributes(
                                                                        'COMP' as "typeCode"
                                                                    ),
                                                                    xmlelement(
                                                                    "observation",
                                                                        xmlattributes(
                                                                            'OBS' as "classCode",
                                                                            'EVN' as "moodCode"
                                                                        ),
                                                                        xmlelement(
                                                                            "code",
                                                                            xmlattributes(
                                                                                '11' as "code",
                                                                                '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                                                '2.0' as "codeSystemVersion",
                                                                                'concomitantTherapy' as "displayName"
                                                                            )
                                                                        ),
                                                                        gom_e2b_r3_get_bl_element(
                                                                            p_type  => 'BL',
                                                                            p_value => d_7_3
                                                                        )
                                                                    )   
                          /* End observation */
                                                                )
                                                        end  
                        /* End component */
                                                )   
                      /* End of organizer */
                                            ),
                                                case
                                                    when l_drughistcount > 0 then    
                    /* End subjectOf2 */
                                                        xmlelement(
                                                            "subjectOf2",
                                                            xmlattributes(
                                                                'SBJ' as "typeCode"
                                                            ),
                                                            xmlelement(
                                                            "organizer",
                                                                xmlattributes(
                                                                    'CATEGORY' as "classCode",
                                                                    'EVN' as "moodCode"
                                                                ),
                                                                xmlelement(
                                                                    "code",
                                                                    xmlattributes(
                                                                        '2' as "code",
                                                                        '2.16.840.1.113883.3.989.2.1.1.20' as "codeSystem",
                                                                        '2.0' as "codeSystemVersion",
                                                                        'drugHistory' as "displayName"
                                                                    )
                                                                ),
                                                                (
                                                                    select
                                                                        xmlagg(xmlelement(
                                                                            "component",
                                                                               xmlattributes(
                                                                                'COMP' as "typeCode"
                                                                            ),
                                                                               xmlelement(
                                                                            "substanceAdministration",
                                                                               xmlattributes(
                                                                                    'SBADM' as "classCode",
                                                                               'EVN' as "moodCode"
                                                                                ),
                                                                               case
                                                                                   when d_8_r_4 is not null
                                                                                        or d_8_r_5 is not null then
                                                                                            xmlelement(
                                                                                                "effectiveTime",
                                                                                       xmlattributes(
                                                                                                    'IVL_TS' as "xsi:type"
                                                                                                ),
                                                                                       case
                                                                                           when d_8_r_4 is not null then
                                                                                                            decode(
                                                                                                                gom_e2b_r3_is_null_flavor
                                                                                                                (d_8_r_4),
                                                                                                                1,
                                                                                                                xmlelement("low",
                                                                                                                           xmlattributes
                                                                                                                           (d_8_r_4 as
                                                                                                                           "nullFlavor"
                                                                                                                           )),
                                                                                                                xmlelement("low",
                                                                                                                           xmlattributes
                                                                                                                           (d_8_r_4 as
                                                                                                                           "value"))
                                                                                                            )
                                                                                       end,
                                                                                       case
                                                                                           when d_8_r_5 is not null then
                                                                                                            decode(
                                                                                                                gom_e2b_r3_is_null_flavor
                                                                                                                (d_8_r_5),
                                                                                                                1,
                                                                                                                xmlelement("high",
                                                                                                                           xmlattributes
                                                                                                                           (d_8_r_5 as
                                                                                                                           "nullFlavor"
                                                                                                                           )),
                                                                                                                xmlelement("high",
                                                                                                                           xmlattributes
                                                                                                                           (d_8_r_5 as
                                                                                                                           "value"))
                                                                                                            )
                                                                                       end
                                                                                            )
                                                                               end,   
                                  /* End effectiveTime*/
                                                                               xmlelement(
                                                                                    "consumable",
                                                                               xmlattributes(
                                                                                        'CSM' as "typeCode"
                                                                                    ),
                                                                               xmlelement(
                                                                                    "instanceOfKind",
                                                                               xmlattributes(
                                                                                            'INST' as "classCode"
                                                                                        ),
                                                                               xmlelement(
                                                                                    "kindOfProduct",
                                                                               xmlattributes(
                                                                                                'MMAT' as "classCode",
                                                                               'KIND' as "determinerCode"
                                                                                            ),
                                                                               case
                                                                                                    when d_8_r_2b is not null then
                                                                                                        xmlelement(
                                                                                                            "code",
                                                                                       xmlattributes(
                                                                                                                'D_8_r_2b' as "code",
                                                                                       'TBD-MPID' as "codeSystem",
                                                                                       d_8_r_2a as "codeSystemVersion"
                                                                                                            )
                                                                                                        )
                                                                                                    when d_8_r_3b is not null then
                                                                                                        xmlelement(
                                                                                                            "code",
                                                                                       xmlattributes(
                                                                                                                'D_8_r_2b' as "code",
                                                                                       'TBD-MPID' as "codeSystem",
                                                                                       d_8_r_2a as "codeSystemVersion"
                                                                                                            )
                                                                                                        )
                                                                               end
                                                                                            case,
                                                                               decode(
                                                                                                gom_e2b_r3_is_null_flavor(d_8_r_1),
                                                                                                null,
                                                                                                null,
                                                                                                1,
                                                                                                xmlelement("name",
                                                                                                           xmlattributes(d_8_r_1 as "nullFlavor"
                                                                                                           )),
                                                                                                xmlelement("name", d_8_r_1)
                                                                                            )
                                                                                        )   
                                        /* End kindOfProduct */
                                                                                    )   
                                      /* End instanceOfKind */
                                                                                ),   
                                    /* End consumable */
                                                                               case
                                                                                   when d_8_r_6a is not null then
                                                                                            xmlelement(
                                                                                                "outboundRelationship2",
                                                                                       xmlattributes(
                                                                                                    'RSON' as "typeCode"
                                                                                                ),
                                                                                       xmlelement(
                                                                                                "observation",
                                                                                       xmlattributes(
                                                                                                        'OBS' as "classCode",
                                                                                       'EVN' as "moodCode"
                                                                                                    ),
                                                                                       xmlelement(
                                                                                                        "code",
                                                                                       xmlattributes(
                                                                                                            '19' as "code",
                                                                                       '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem"
                                                                                       ,
                                                                                       '2.0' as "codeSystemVersion",
                                                                                       'indication' as "displayName"
                                                                                                        )
                                                                                                    ),
                                                                                       xmlelement(
                                                                                                        "value",
                                                                                       xmlattributes(
                                                                                                            'CE' as "xsi:type",
                                                                                       d_8_r_6b as "code",
                                                                                       '2.16.840.1.113883.6.163' as "codeSystem",
                                                                                       rpad(d_8_r_6a, 4, '.0') as "codeSystemVersion"
                                                                                                        )
                                                                                                    )
                                                                                                )   
                                            /* End observation */
                                                                                            )
                                                                               end,   
                                          /*  outboundRelationship2 */
                                                                               case
                                                                                   when d_8_r_7b is not null then
                                                                                            xmlelement(
                                                                                                "outboundRelationship2",
                                                                                       xmlattributes(
                                                                                                    'CAUS' as "typeCode"
                                                                                                ),
                                                                                       xmlelement(
                                                                                                "observation",
                                                                                       xmlattributes(
                                                                                                        'OBS' as "classCode",
                                                                                       'EVN' as "moodCode"
                                                                                                    ),
                                                                                       xmlelement(
                                                                                                        "code",
                                                                                       xmlattributes(
                                                                                                            '29' as "code",
                                                                                       '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem"
                                                                                       ,
                                                                                       '2.0' as "codeSystemVersion",
                                                                                       'reaction' as "displayName"
                                                                                                        )
                                                                                                    ),
                                                                                       xmlelement(
                                                                                                        "value",
                                                                                       xmlattributes(
                                                                                                            'CE' as "xsi:type",
                                                                                       d_8_r_7b as "code",
                                                                                       '2.16.840.1.113883.6.163' as "codeSystem",
                                                                                       rpad(d_8_r_7a, 4, '.0') as "codeSystemVersion"
                                                                                                        )
                                                                                                    )
                                                                                                )   
                                            /* End observation */
                                                                                            )
                                                                               end  
                                          /*  outboundRelationship2 */
                                                                            )   
                                  /* End substanceAdministration */
                                                                        )   
                                /* End component */)
                                                                    from
                                                                        gom_e2br3_d_8_r
                                                                    where
                                                                            gom_e2br3_d_8_r.master_id = gom_e2br3_c.master_id
                                                                        and gom_e2br3_d_8_r.revision = gom_e2br3_c.revision
                                                                )
                                                            )   
                        /* End of organizer */
                                                        )
                                                end,   
                      /* End subjectOf2 */   
                      /* ----------------- Causes of Death --------------------*/
                                            (
                                                select
                                                    xmlagg(xmlelement(
                                                        "subjectOf2",
                                                           xmlattributes(
                                                            'SBJ' as "typeCode"
                                                        ),
                                                           xmlelement(
                                                        "observation",
                                                           xmlattributes(
                                                                'OBS' as "classCode",
                                                           'EVN' as "moodCode"
                                                            ),
                                                           xmlelement(
                                                                "code",
                                                           xmlattributes(
                                                                    '32' as "code",
                                                           '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                           '2.0' as "codeSystemVersion",
                                                           'reportedCauseOfDeath' as "displayName"
                                                                )
                                                            ),
                                                           xmlelement(
                                                                "value",
                                                           xmlattributes(
                                                                    'CE' as "xsi:type",
                                                           d_9_2_r_1b as "code",
                                                           '2.16.840.1.113883.6.163' as "codeSystem",
                                                           rpad(d_9_2_r_1a, 4, '.0') as "codeSystemVersion"
                                                                ),
                                                           xmlelement(
                                                                "originalText",
                                                                d_9_2_r_2
                                                                )
                                                            )   
                                /* End value */
                                                        )   
                              /* End observation */
                                                    )   
                            /* End subjectOf2 */)
                                                from
                                                    gom_e2br3_d_9_2_r
                                                where
                                                        gom_e2br3_d_9_2_r.master_id = gom_e2br3_c.master_id
                                                    and gom_e2br3_d_9_2_r.revision = gom_e2br3_c.revision
                                            ),
                                                case
                                                    when d_9_3 is not null
                                                         or(
                                                        select
                                                            count(1)
                                                        from
                                                            gom_e2br3_d_9_4_r
                                                        where
                                                                gom_e2br3_d_9_4_r.master_id = gom_e2br3_c.master_id
                                                            and gom_e2br3_d_9_4_r.revision = gom_e2br3_c.revision
                                                    ) > 0 then
                                                        xmlelement(
                                                            "subjectOf2",
                                                            xmlattributes(
                                                                'SBJ' as "typeCode"
                                                            ),
                                                            xmlelement(
                                                            "observation",
                                                                xmlattributes(
                                                                    'OBS' as "classCode",
                                                                    'EVN' as "moodCode"
                                                                ),
                                                                xmlelement(
                                                                    "code",
                                                                    xmlattributes(
                                                                        '5' as "code",
                                                                        '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                                        '2.0' as "codeSystemVersion",
                                                                        'autopsy' as "displayName"
                                                                    )
                                                                ),
                                                                    case
                                                                        when d_9_3 is not null then
                                                                            decode(
                                                                                gom_e2b_r3_is_null_flavor(d_9_3),
                                                                                null,
                                                                                null,
                                                                                1,
                                                                                xmlelement(
                                                                                    "value",
                                                                                   xmlattributes(
                                                                                        'BL' as "xsi:type",
                                                                                   d_9_3 as "nullFlavor"
                                                                                    )
                                                                                ),
                                                                                gom_e2b_r3_get_bl_element(
                                                                                    p_type  => 'BL',
                                                                                    p_value => d_9_3
                                                                                )
                                                                            )
                                                                    end,
                                                                (
                                                                    select
                                                                        xmlagg(xmlelement(
                                                                            "outboundRelationship2",
                                                                               xmlattributes(
                                                                                'DRIV' as "typeCode"
                                                                            ),
                                                                               xmlelement(
                                                                            "observation",
                                                                               xmlattributes(
                                                                                    'OBS' as "classCode",
                                                                               'EVN' as "moodCode"
                                                                                ),
                                                                               xmlelement(
                                                                                    "code",
                                                                               xmlattributes(
                                                                                        '8' as "code",
                                                                               '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                                               '2.0' as "codeSystemVersion",
                                                                               'causeOfDeath' as "displayName"
                                                                                    )
                                                                                ),
                                                                               xmlelement(
                                                                                    "value",
                                                                               xmlattributes(
                                                                                        'CE' as "xsi:type",
                                                                               d_9_4_r_1b as "code",
                                                                               '2.16.840.1.113883.6.163' as "codeSystem",
                                                                               rpad(d_9_4_r_1a, 4, '.0') as "codeSystemVersion"
                                                                                    ),
                                                                               xmlelement(
                                                                                    "originalText",
                                                                                    d_9_4_r_2
                                                                                    )
                                                                                )   
                                    /* End value */
                                                                            )   
                                  /* End observation*/
                                                                        )   
                                /* End outboundRelationship2 */)
                                                                    from
                                                                        gom_e2br3_d_9_4_r
                                                                    where
                                                                            gom_e2br3_d_9_4_r.master_id = gom_e2br3_c.master_id
                                                                        and gom_e2br3_d_9_4_r.revision = gom_e2br3_c.revision
                                                                )
                                                            )   
                        /* End observation */
                                                        )
                                                end,   
                      /* End subjectOf2 */   
                      /* ------------------------------------ Reactions -------------------------------- */
                                            (
                                                select
                                                    xmlagg(xmlelement(
                                                        "subjectOf2",
                                                           xmlattributes(
                                                            'SBJ' as "typeCode"
                                                        ),
                                                           xmlelement(
                                                        "observation",
                                                           xmlattributes(
                                                                'OBS' as "classCode",
                                                           'EVN' as "moodCode"
                                                            ),
                                                           xmlelement(
                                                                "id",
                                                           xmlattributes(
                                                                    gom_e2br3_e.uuid as "root"
                                                                )
                                                            ),   
                                /* UNIQUE EVENT ID */
                                                           xmlelement(
                                                                "code",
                                                           xmlattributes(
                                                                    '29' as "code",
                                                           '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                           '2.0' as "codeSystemVersion",
                                                           'reaction' as "displayName"
                                                                )
                                                            ),   

                                -- Start, stop and duration populated  
                                                           case
                                                                    when e_i_4 is not null
                                                                         and e_i_5 is not null
                                                                         and e_i_6a is not null then
                                                                        xmlelement(
                                                                            "effectiveTime",
                                                                   xmlattributes('SXPR_TS' as "xsi:type"),
                                                                   xmlelement(
                                                                                "comp",
                                                                   xmlattributes('IVL_TS' as "xsi:type"),
                                                                   decode(
                                                                                    gom_e2b_r3_is_null_flavor(e_i_4),
                                                                                    null,
                                                                                    null,
                                                                                    1,
                                                                                    xmlelement("low",
                                                                                               xmlattributes(e_i_4 as "nullFlavor")),
                                                                                    xmlelement("low",
                                                                                               xmlattributes(e_i_4 as "value"))
                                                                                ),
                                                                   decode(
                                                                                    gom_e2b_r3_is_null_flavor(e_i_5),
                                                                                    null,
                                                                                    null,
                                                                                    1,
                                                                                    xmlelement("high",
                                                                                               xmlattributes(e_i_5 as "nullFlavor")),
                                                                                    xmlelement("high",
                                                                                               xmlattributes(e_i_5 as "value"))
                                                                                )
                                                                            ),
                                                                   xmlelement(
                                                                                "comp",
                                                                   xmlattributes(
                                                                                    'IVL_TS' as "xsi:type",
                                                                   'A' as "operator"
                                                                                ),
                                                                   xmlelement(
                                                                                "width",
                                                                   xmlattributes(
                                                                                        e_i_6a as "value",
                                                                   e_i_6b as "unit"
                                                                                    )
                                                                                )
                                                                            )
                                                                        )  

                               -- Start or stop and duration populated  
                                                                    when(decode(e_i_4, null, 0, 1) + decode(e_i_5, null, 0, 1) = 1)
                                                                        and e_i_6a is not null then
                                                                        xmlelement(
                                                                            "effectiveTime",
                                                                   xmlattributes('IVL_TS' as "xsi:type"),
                                                                   case
                                                                       when e_i_4 is not null then
                                                                                        decode(
                                                                                            gom_e2b_r3_is_null_flavor(e_i_4),
                                                                                            null,
                                                                                            null,
                                                                                            1,
                                                                                            xmlelement("low",
                                                                                                       xmlattributes(e_i_4 as "nullFlavor"
                                                                                                       )),
                                                                                            xmlelement("low",
                                                                                                       xmlattributes(e_i_4 as "value"
                                                                                                       ))
                                                                                        )
                                                                   end,
                                                                   xmlelement(
                                                                                "width",
                                                                   xmlattributes(
                                                                                    e_i_6a as "value",
                                                                   e_i_6b as "unit"
                                                                                )
                                                                            ),
                                                                   case
                                                                       when e_i_5 is not null then
                                                                                        decode(
                                                                                            gom_e2b_r3_is_null_flavor(e_i_5),
                                                                                            null,
                                                                                            null,
                                                                                            1,
                                                                                            xmlelement("high",
                                                                                                       xmlattributes(e_i_5 as "nullFlavor"
                                                                                                       )),
                                                                                            xmlelement("high",
                                                                                                       xmlattributes(e_i_5 as "value"
                                                                                                       ))
                                                                                        )
                                                                   end
                                                                        )   

                                -- Only duration
                                                                    when e_i_4 is null
                                                                         and e_i_5 is null
                                                                         and e_i_6a is not null then
                                                                        xmlelement(
                                                                            "effectiveTime",
                                                                   xmlattributes(
                                                                                'IVL_TS' as "xsi:type"
                                                                            ),
                                                                   xmlelement(
                                                                            "width",
                                                                   xmlattributes(
                                                                                    e_i_6a as "value",
                                                                   e_i_6b as "unit"
                                                                                )
                                                                            )
                                                                        )

                                -- Without duration  
                                                                    when(e_i_4 is not null
                                                                         or e_i_5 is not null)
                                                                        and e_i_6a is null then
                                                                        xmlelement(
                                                                            "effectiveTime",
                                                                   xmlattributes(
                                                                                'IVL_TS' as "xsi:type"
                                                                            ),
                                                                   case
                                                                       when e_i_4 is not null then
                                                                                        decode(
                                                                                            gom_e2b_r3_is_null_flavor(e_i_4),
                                                                                            null,
                                                                                            null,
                                                                                            1,
                                                                                            xmlelement("low",
                                                                                                       xmlattributes(e_i_4 as "nullFlavor"
                                                                                                       )),
                                                                                            xmlelement("low",
                                                                                                       xmlattributes(e_i_4 as "value"
                                                                                                       ))
                                                                                        )
                                                                   end,
                                                                   case
                                                                       when e_i_5 is not null then
                                                                                        decode(
                                                                                            gom_e2b_r3_is_null_flavor(e_i_5),
                                                                                            null,
                                                                                            null,
                                                                                            1,
                                                                                            xmlelement("high",
                                                                                                       xmlattributes(e_i_5 as "nullFlavor"
                                                                                                       )),
                                                                                            xmlelement("high",
                                                                                                       xmlattributes(e_i_5 as "value"
                                                                                                       ))
                                                                                        )
                                                                   end
                                                                        )
                                                           end,  

                                  /* End effectiveTime*/

                                                           case
                                                               when e_i_2_1b is not null then
                                                                        xmlelement(
                                                                            "value",
                                                                   xmlattributes(
                                                                                'CE' as "xsi:type",
                                                                   e_i_2_1b as "code",
                                                                   '2.16.840.1.113883.6.163' as "codeSystem",
                                                                   rpad(e_i_2_1a, 4, '.0') as "codeSystemVersion"
                                                                            ),
                                                                   case
                                                                       when e_i_1_1b is not null 
                                      /* HLP-7478 - switchable section via codelist*/
                                                                            and not exists(
                                                                                        select
                                                                                            1
                                                                                        from
                                                                                            gom_lv
                                                                                        where
                                                                                                lv_refid = 1003
                                                                                            and lv_charval1 = 'P620_E_I_1_1A'
                                                                                            and lv_numval4 = 1 /* Hide*/
                                                                                    ) then
                                                                                        xmlelement(
                                                                                            "originalText",
                                                                           xmlattributes(
                                                                                                nvl((
                                                                                                    select
                                                                                                        lower(lv_charval3)
                                                                                                    from
                                                                                                        gom_lv
                                                                                                    where
                                                                                                            lv_refid = 521
                                                                                                        and lv_charval1 = e_i_1_1b
                                                                                                ),
                                                                                                    e_i_1_1b) as "language"
                                                                                            ),
                                                                                            e_i_1_1a
                                                                                        )
                                                                   end
                                                                        )
                                                           end,   

                                  /* End value */
                                                           case
                                                               when e_i_9 is not null then
                                                                        xmlelement(
                                                                            "location",
                                                                   xmlattributes(
                                                                                'LOC' as "typeCode"
                                                                            ),
                                                                   xmlelement(
                                                                            "locatedEntity",
                                                                   xmlattributes(
                                                                                    'LOCE' as "classCode"
                                                                                ),
                                                                   xmlelement(
                                                                            "locatedPlace",
                                                                   xmlattributes(
                                                                                        'COUNTRY' as "classCode",
                                                                   'INSTANCE' as "determinerCode"
                                                                                    ),
                                                                   xmlelement(
                                                                            "code",
                                                                   xmlattributes(
                                                                                            replace(e_i_9, 'XI', l_xireplace) as "code"
                                                                                            ,
                                                                   '1.0.3166.1.2.2' as "codeSystem"
                                                                                        )
                                                                                    )
                                                                                )   
                                      /* End locatedPlace */
                                                                            )   
                                    /* End locatedEntity */
                                                                        )
                                                           end,   
                                  /* End location */
                                                           case
                                                               when e_i_1_2 is not null then
                                                                        xmlelement(
                                                                            "outboundRelationship2",
                                                                   xmlattributes(
                                                                                'PERT' as "typeCode"
                                                                            ),
                                                                   xmlelement(
                                                                            "observation",
                                                                   xmlattributes(
                                                                                    'OBS' as "classCode",
                                                                   'EVN' as "moodCode"
                                                                                ),
                                                                   xmlelement(
                                                                                    "code",
                                                                   xmlattributes(
                                                                                        '30' as "code",
                                                                   '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                                   '2.0' as "codeSystemVersion",
                                                                   'reactionForTranslation' as "displayName"
                                                                                    )
                                                                                ),
                                                                   xmlelement(
                                                                                    "value",
                                                                   xmlattributes(
                                                                                        'ED' as "xsi:type"
                                                                                    ),
                                                                                    e_i_1_2
                                                                                )
                                                                            )   
                                    /* End observation */
                                                                        )
                                                           end,   
                                  /*  outboundRelationship2 */
                                                           case
                                                               when e_i_3_1 is not null then
                                                                        xmlelement(
                                                                            "outboundRelationship2",
                                                                   xmlattributes(
                                                                                'PERT' as "typeCode"
                                                                            ),
                                                                   xmlelement(
                                                                            "observation",
                                                                   xmlattributes(
                                                                                    'OBS' as "classCode",
                                                                   'EVN' as "moodCode"
                                                                                ),
                                                                   xmlelement(
                                                                                    "code",
                                                                   xmlattributes(
                                                                                        '37' as "code",
                                                                   '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                                   '2.0' as "codeSystemVersion",
                                                                   'termHighlightedByReporter' as "displayName"
                                                                                    )
                                                                                ),
                                                                   xmlelement(
                                                                                    "value",
                                                                   xmlattributes(
                                                                                        'CE' as "xsi:type",
                                                                   e_i_3_1 as "code",
                                                                   '2.16.840.1.113883.3.989.2.1.1.10' as "codeSystem",
                                                                   '2.0' as "codeSystemVersion"
                                                                                    )
                                                                                )
                                                                            )   
                                    /* End observation */
                                                                        )
                                                           end,   
                                  /*  outboundRelationship2 */
                                                           xmlelement(
                                                                "outboundRelationship2",
                                                           xmlattributes(
                                                                    'PERT' as "typeCode"
                                                                ),
                                                           xmlelement(
                                                                "observation",
                                                           xmlattributes(
                                                                        'OBS' as "classCode",
                                                           'EVN' as "moodCode"
                                                                    ),
                                                           xmlelement(
                                                                        "code",
                                                           xmlattributes(
                                                                            '34' as "code",
                                                           '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                           '2.0' as "codeSystemVersion",
                                                           'resultsInDeath' as "displayName"
                                                                        )
                                                                    ),
                                                           decode(
                                                                        gom_e2b_r3_is_null_flavor(e_i_3_2a),
                                                                        null,
                                                                        null,
                                                                        1,
                                                                        xmlelement(
                                                                                  "value",
                                                                        xmlattributes(
                                                                                      'BL' as "xsi:type",
                                                                        e_i_3_2a as "nullFlavor"
                                                                                  )
                                                                              ),
                                                                        gom_e2b_r3_get_bl_element(
                                                                                  p_type  => 'BL',
                                                                                  p_value => e_i_3_2a
                                                                              )
                                                                    )
                                                                )  
                                      /* End observation */
                                                            ),   
                                    /*  outboundRelationship2 */
                                                           xmlelement(
                                                                "outboundRelationship2",
                                                           xmlattributes(
                                                                    'PERT' as "typeCode"
                                                                ),
                                                           xmlelement(
                                                                "observation",
                                                           xmlattributes(
                                                                        'OBS' as "classCode",
                                                           'EVN' as "moodCode"
                                                                    ),
                                                           xmlelement(
                                                                        "code",
                                                           xmlattributes(
                                                                            '21' as "code",
                                                           '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                           '2.0' as "codeSystemVersion",
                                                           'isLifeThreatening' as "displayName"
                                                                        )
                                                                    ),
                                                           decode(
                                                                        gom_e2b_r3_is_null_flavor(e_i_3_2b),
                                                                        null,
                                                                        null,
                                                                        1,
                                                                        xmlelement(
                                                                                  "value",
                                                                        xmlattributes(
                                                                                      'BL' as "xsi:type",
                                                                        e_i_3_2b as "nullFlavor"
                                                                                  )
                                                                              ),
                                                                        gom_e2b_r3_get_bl_element(
                                                                                  p_type  => 'BL',
                                                                                  p_value => e_i_3_2b
                                                                              )
                                                                    )
                                                                )   
                                        /* End observation */
                                                            ),   
                                      /*  outboundRelationship2 */
                                                           xmlelement(
                                                                "outboundRelationship2",
                                                           xmlattributes(
                                                                    'PERT' as "typeCode"
                                                                ),
                                                           xmlelement(
                                                                "observation",
                                                           xmlattributes(
                                                                        'OBS' as "classCode",
                                                           'EVN' as "moodCode"
                                                                    ),
                                                           xmlelement(
                                                                        "code",
                                                           xmlattributes(
                                                                            '33' as "code",
                                                           '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                           '2.0' as "codeSystemVersion",
                                                           'requiresInpatientHospitalization' as "displayName"
                                                                        )
                                                                    ),
                                                           decode(
                                                                        gom_e2b_r3_is_null_flavor(e_i_3_2c),
                                                                        null,
                                                                        null,
                                                                        1,
                                                                        xmlelement(
                                                                                  "value",
                                                                        xmlattributes(
                                                                                      'BL' as "xsi:type",
                                                                        e_i_3_2c as "nullFlavor"
                                                                                  )
                                                                              ),
                                                                        gom_e2b_r3_get_bl_element(
                                                                                  p_type  => 'BL',
                                                                                  p_value => e_i_3_2c
                                                                              )
                                                                    )
                                                                )   
                                          /* End observation */
                                                            ),   
                                        /*  outboundRelationship2 */
                                                           xmlelement(
                                                                "outboundRelationship2",
                                                           xmlattributes(
                                                                    'PERT' as "typeCode"
                                                                ),
                                                           xmlelement(
                                                                "observation",
                                                           xmlattributes(
                                                                        'OBS' as "classCode",
                                                           'EVN' as "moodCode"
                                                                    ),
                                                           xmlelement(
                                                                        "code",
                                                           xmlattributes(
                                                                            '35' as "code",
                                                           '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                           '2.0' as "codeSystemVersion",
                                                           'resultsInPersistentOrSignificantDisability' as "displayName"
                                                                        )
                                                                    ),
                                                           decode(
                                                                        gom_e2b_r3_is_null_flavor(e_i_3_2d),
                                                                        null,
                                                                        null,
                                                                        1,
                                                                        xmlelement(
                                                                                  "value",
                                                                        xmlattributes(
                                                                                      'BL' as "xsi:type",
                                                                        e_i_3_2d as "nullFlavor"
                                                                                  )
                                                                              ),
                                                                        gom_e2b_r3_get_bl_element(
                                                                                  p_type  => 'BL',
                                                                                  p_value => e_i_3_2d
                                                                              )
                                                                    )
                                                                )   
                                            /* End observation */
                                                            ),   
                                          /*  outboundRelationship2 */
                                                           xmlelement(
                                                                "outboundRelationship2",
                                                           xmlattributes(
                                                                    'PERT' as "typeCode"
                                                                ),
                                                           xmlelement(
                                                                "observation",
                                                           xmlattributes(
                                                                        'OBS' as "classCode",
                                                           'EVN' as "moodCode"
                                                                    ),
                                                           xmlelement(
                                                                        "code",
                                                           xmlattributes(
                                                                            '12' as "code",
                                                           '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                           '2.0' as "codeSystemVersion",
                                                           'congenitalAnomalyBirthDefect' as "displayName"
                                                                        )
                                                                    ),
                                                           decode(
                                                                        gom_e2b_r3_is_null_flavor(e_i_3_2e),
                                                                        null,
                                                                        null,
                                                                        1,
                                                                        xmlelement(
                                                                                  "value",
                                                                        xmlattributes(
                                                                                      'BL' as "xsi:type",
                                                                        e_i_3_2e as "nullFlavor"
                                                                                  )
                                                                              ),
                                                                        gom_e2b_r3_get_bl_element(
                                                                                  p_type  => 'BL',
                                                                                  p_value => e_i_3_2e
                                                                              )
                                                                    )
                                                                )   
                                              /* End observation */
                                                            ),   
                                            /*  outboundRelationship2 */
                                                           xmlelement(
                                                                "outboundRelationship2",
                                                           xmlattributes(
                                                                    'PERT' as "typeCode"
                                                                ),
                                                           xmlelement(
                                                                "observation",
                                                           xmlattributes(
                                                                        'OBS' as "classCode",
                                                           'EVN' as "moodCode"
                                                                    ),
                                                           xmlelement(
                                                                        "code",
                                                           xmlattributes(
                                                                            '26' as "code",
                                                           '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                           '2.0' as "codeSystemVersion",
                                                           'otherMedicallyImportantCondition' as "displayName"
                                                                        )
                                                                    ),
                                                           decode(
                                                                        gom_e2b_r3_is_null_flavor(e_i_3_2f),
                                                                        null,
                                                                        null,
                                                                        1,
                                                                        xmlelement(
                                                                                  "value",
                                                                        xmlattributes(
                                                                                      'BL' as "xsi:type",
                                                                        e_i_3_2f as "nullFlavor"
                                                                                  )
                                                                              ),
                                                                        gom_e2b_r3_get_bl_element(
                                                                                  p_type  => 'BL',
                                                                                  p_value => e_i_3_2f
                                                                              )
                                                                    )
                                                                )   
                                                /* End observation */
                                                            ),
                                             /*  outboundRelationship2 */
                                                           xmlelement(
                                                                "outboundRelationship2",
                                                           xmlattributes(
                                                                    'PERT' as "typeCode"
                                                                ),
                                                           xmlelement(
                                                                "observation",
                                                           xmlattributes(
                                                                        'OBS' as "classCode",
                                                           'EVN' as "moodCode"
                                                                    ),
                                                           xmlelement(
                                                                        "code",
                                                           xmlattributes(
                                                                            '7' as "code",
                                                           '2.16.840.1.113883.3.989.5.1.2.2.1.3' as "codeSystem",
                                                           'requiredIntervention' as "displayName"
                                                                        )
                                                                    ),
                                                           gom_e2b_r3_get_bl_element(
                                                                        p_type  => 'BL',
                                                                        p_value => nvl(fda_e_i_3_2h, 'NI')
                                                                    )
                                                                )   
                                                /* End observation */
                                                            ),  
                                              /*  outboundRelationship2 */
                                                           xmlelement(
                                                                "outboundRelationship2",
                                                           xmlattributes(
                                                                    'PERT' as "typeCode"
                                                                ),
                                                           xmlelement(
                                                                "observation",
                                                           xmlattributes(
                                                                        'OBS' as "classCode",
                                                           'EVN' as "moodCode"
                                                                    ),
                                                           xmlelement(
                                                                        "code",
                                                           xmlattributes(
                                                                            '27' as "code",
                                                           '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                           '2.0' as "codeSystemVersion",
                                                           'outcome' as "displayName"
                                                                        )
                                                                    ),
                                                           case
                                                               when e_i_7 is not null then
                                                                                xmlelement(
                                                                                    "value",
                                                                   xmlattributes(
                                                                                        'CE' as "xsi:type",
                                                                   nvl((
                                                                                            select
                                                                                                lv_numval2
                                                                                            from
                                                                                                gom_lv
                                                                                            where
                                                                                                    lv_refid = 519
                                                                                                and lv_numval1 = e_i_7
                                                                                        ), e_i_7) as "code",   --try to decode if R3 code specified AS "code",   
                                                                   '2.16.840.1.113883.3.989.2.1.1.11' as "codeSystem",
                                                                   '2.0' as "codeSystemVersion"
                                                                                    )
                                                                                )
                                                           end
                                                                )   
                                                /* End observation */
                                                            ),   
                                              /* End outboundRelationship2 */
                                                           case
                                                               when e_i_8 is not null then
                                                                        xmlelement(
                                                                            "outboundRelationship2",
                                                                   xmlattributes(
                                                                                'PERT' as "typeCode"
                                                                            ),
                                                                   xmlelement(
                                                                            "observation",
                                                                   xmlattributes(
                                                                                    'OBS' as "classCode",
                                                                   'EVN' as "moodCode"
                                                                                ),
                                                                   xmlelement(
                                                                                    "code",
                                                                   xmlattributes(
                                                                                        '24' as "code",
                                                                   '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                                   '2.0' as "codeSystemVersion",
                                                                   'medicalConfirmationByHealthProfessional' as "displayName"
                                                                                    )
                                                                                ),
                                                                   gom_e2b_r3_get_bl_element(
                                                                                    p_type  => 'BL',
                                                                                    p_value => e_i_8
                                                                                )
                                                                            )   
                                                /* End observation */
                                                                        )
                                                           end  
                                              /* End outboundRelationship2 */
                                                        )   
                                            /* End observation */
                                                    )   
                                          /* End subjectOf2 */)
                                                from
                                                    gom_e2br3_e
                                                where
                                                        gom_e2br3_e.master_id = gom_e2br3_c.master_id
                                                    and gom_e2br3_e.revision = gom_e2br3_c.revision
                                            ),   
                                      /* End subjectOf2 */
                                                case
                                                    when l_testscount > 0 then
                                                        xmlelement(
                                                            "subjectOf2",
                                                            xmlattributes(
                                                                'SBJ' as "typeCode"
                                                            ),
                                                            xmlelement(
                                                            "organizer",
                                                                xmlattributes(
                                                                    'CATEGORY' as "classCode",
                                                                    'EVN' as "moodCode"
                                                                ),
                                                                xmlelement(
                                                                    "code",
                                                                    xmlattributes(
                                                                        '3' as "code",
                                                                        '2.16.840.1.113883.3.989.2.1.1.20' as "codeSystem",
                                                                        '2.0' as "codeSystemVersion",
                                                                        'testsAndProceduresRelevantToTheInvestigation' as "displayName"
                                                                    )
                                                                ),   
                                          /* -------------------------- Tests -------------------------------- */

                                                                (
                                                                    select
                                                                        xmlagg(xmlelement(
                                                                            "component",
                                                                               xmlattributes(
                                                                                'COMP' as "typeCode"
                                                                            ),
                                                                               xmlelement(
                                                                            "observation",
                                                                               xmlattributes(
                                                                                    'OBS' as "classCode",
                                                                               'EVN' as "moodCode"
                                                                                ), 

													   /* HLP-7685 and HLP-7088 */
                                                                               case
                                                                                        when f_r_2_1 is not null
                                                                                             and f_r_2_2a is not null then
                                                                                            xmlelement(
                                                                                                "code",
                                                                                       xmlattributes(
                                                                                                    f_r_2_2b as "code",
                                                                                       '2.16.840.1.113883.6.163' as "codeSystem",
                                                                                       rpad(f_r_2_2a, 4, '.0') as "codeSystemVersion"
                                                                                                ),
                                                                                       xmlelement(
                                                                                                "originalText",
                                                                                                f_r_2_1
                                                                                                )
                                                                                            )
                                                                                        when f_r_2_2a is not null then
                                                                                            xmlelement(
                                                                                                "code",
                                                                                       xmlattributes(
                                                                                                    f_r_2_2b as "code",
                                                                                       '2.16.840.1.113883.6.163' as "codeSystem",
                                                                                       rpad(f_r_2_2a, 4, '.0') as "codeSystemVersion"
                                                                                                )
                                                                                            )
                                                                                        when f_r_2_1 is not null
                                                                                             and f_r_2_2a is null then
                                                                                            xmlelement(
                                                                                                "code",
                                                                                       xmlelement(
                                                                                                    "originalText",
                                                                                                    f_r_2_1
                                                                                                )
                                                                                            )
                                                                               end,  

                                                    /* End code*/   

                                                    /* Test results */     

                                                      /* Added hardcoded conversion of ASKU to UNK - ASKU is not allowed but used by some integrations (ArisG) 

                                                      */   
													--CUST-821
                                                                               decode(
                                                                                    gom_e2b_r3_is_null_flavor(f_r_1),
                                                                                    1,
                                                                                    xmlelement("effectiveTime",
                                                                                               xmlattributes(replace(
                                                                                        nvl(f_r_1, 'UNK'),
                                                                                        'ASKU',
                                                                                        'UNK'
                                                                                    ) as "nullFlavor")),
                                                                                    xmlelement("effectiveTime",
                                                                                               xmlattributes(f_r_1 as "value"))
                                                                                ),
                                                                               case
                                                                                        when gom_e2b_r3_is_null_flavor(f_r_3_2) = 1 then
                                                                                            xmlelement(
                                                                                                "value",
                                                                                       xmlattributes(
                                                                                                    'IVL_PQ' as "xsi:type"
                                                                                                ),
                                                                                       xmlelement(
                                                                                                "center",
                                                                                       xmlattributes(
                                                                                                        f_r_3_2 as "nullFlavor"
                                                                                                    )
                                                                                                )
                                                                                            )
                                                                                        when f_r_3_2 is not null
                                                                                             and substr(f_r_3_2, 1, 2) = '<=' then
                                                                                            xmlelement(
                                                                                                "value",
                                                                                       xmlattributes('IVL_PQ' as "xsi:type"),
                                                                                       xmlelement(
                                                                                                    "low",
                                                                                       xmlattributes(
                                                                                                        'NINF' as "nullFlavor"
                                                                                                    )
                                                                                                ),
                                                                                       xmlelement(
                                                                                                    "high",
                                                                                       xmlattributes(
                                                                                                        trim(replace(f_r_3_2, '<=', ''
                                                                                                        )) as "value",
                                                                                       f_r_3_3 as "unit",
                                                                                       'true' as "inclusive"
                                                                                                    )
                                                                                                )
                                                                                            )
                                                                                        when f_r_3_2 is not null
                                                                                             and substr(f_r_3_2, 1, 2) = '>=' then
                                                                                            xmlelement(
                                                                                                "value",
                                                                                       xmlattributes('IVL_PQ' as "xsi:type"),
                                                                                       xmlelement(
                                                                                                    "low",
                                                                                       xmlattributes(
                                                                                                        trim(replace(f_r_3_2, '>=', ''
                                                                                                        )) as "value",
                                                                                       f_r_3_3 as "unit",
                                                                                       'true' as "inclusive"
                                                                                                    )
                                                                                                ),
                                                                                       xmlelement(
                                                                                                    "high",
                                                                                       xmlattributes(
                                                                                                        'PINF' as "nullFlavor"
                                                                                                    )
                                                                                                )
                                                                                            )
                                                                                        when f_r_3_2 is not null
                                                                                             and substr(f_r_3_2, 1, 1) = '<' then
                                                                                            xmlelement(
                                                                                                "value",
                                                                                       xmlattributes('IVL_PQ' as "xsi:type"),
                                                                                       xmlelement(
                                                                                                    "low",
                                                                                       xmlattributes(
                                                                                                        'NINF' as "nullFlavor"
                                                                                                    )
                                                                                                ),
                                                                                       xmlelement(
                                                                                                    "high",
                                                                                       xmlattributes(
                                                                                                        trim(replace(f_r_3_2, '<', ''
                                                                                                        )) as "value",
                                                                                       f_r_3_3 as "unit",
                                                                                       'false' as "inclusive"
                                                                                                    )
                                                                                                )
                                                                                            )
                                                                                        when f_r_3_2 is not null
                                                                                             and substr(f_r_3_2, 1, 1) = '>' then
                                                                                            xmlelement(
                                                                                                "value",
                                                                                       xmlattributes('IVL_PQ' as "xsi:type"),
                                                                                       xmlelement(
                                                                                                    "low",
                                                                                       xmlattributes(
                                                                                                        trim(replace(f_r_3_2, '>', ''
                                                                                                        )) as "value",
                                                                                       f_r_3_3 as "unit",
                                                                                       'false' as "inclusive"
                                                                                                    )
                                                                                                ),
                                                                                       xmlelement(
                                                                                                    "high",
                                                                                       xmlattributes(
                                                                                                        'PINF' as "nullFlavor"
                                                                                                    )
                                                                                                )
                                                                                            )
                                                                                        when f_r_3_2 is not null then
                                                                                            xmlelement(
                                                                                                "value",
                                                                                       xmlattributes(
                                                                                                    'IVL_PQ' as "xsi:type"
                                                                                                ),
                                                                                       xmlelement(
                                                                                                "center",
                                                                                       xmlattributes(
                                                                                                        f_r_3_2 as "value",
                                                                                       f_r_3_3 as "unit"
                                                                                                    )
                                                                                                )
                                                                                            )
                                                                                        when f_r_3_4 is not null then
                                                                                            xmlelement(
                                                                                                "value",
                                                                                       xmlattributes(
                                                                                                    'ED' as "xsi:type"
                                                                                                ),
                                                                                                f_r_3_4
                                                                                            )
                                                                               end,
                                                                               case
                                                                                   when f_r_3_1 is not null then
                                                                                            xmlelement(
                                                                                                "interpretationCode",
                                                                                       xmlattributes(
                                                                                                    f_r_3_1 as "code",
                                                                                       '2.16.840.1.113883.3.989.2.1.1.12' as "codeSystem"
                                                                                       ,
                                                                                       '2.0' as "codeSystemVersion"
                                                                                                )
                                                                                            )
                                                                               end,
                                                                               case
                                                                                   when f_r_4 is not null then
                                                                                            xmlelement(
                                                                                                "referenceRange",
                                                                                       xmlattributes(
                                                                                                    'REFV' as "typeCode"
                                                                                                ),
                                                                                       xmlelement(
                                                                                                "observationRange",
                                                                                       xmlattributes(
                                                                                                        'OBS' as "classCode",
                                                                                       'EVN.CRT' as "moodCode"
                                                                                                    ),
                                                                                       xmlelement(
                                                                                                        "value",
                                                                                       xmlattributes(
                                                                                                            'PQ' as "xsi:type",
                                                                                       f_r_4 as "value",
                                                                                       f_r_4_unit as "unit"
                                                                                                        )
                                                                                                    ),
                                                                                       xmlelement(
                                                                                                        "interpretationCode",
                                                                                       xmlattributes(
                                                                                                            'L' as "code",
                                                                                       '2.16.840.1.113883.5.83' as "codeSystem"
                                                                                                        )
                                                                                                    )
                                                                                                )   
                                                      /* End observationRange */
                                                                                            )
                                                                               end,   
                                                    /* End referenceRange */
                                                                               case
                                                                                   when f_r_5 is not null then
                                                                                            xmlelement(
                                                                                                "referenceRange",
                                                                                       xmlattributes(
                                                                                                    'REFV' as "typeCode"
                                                                                                ),
                                                                                       xmlelement(
                                                                                                "observationRange",
                                                                                       xmlattributes(
                                                                                                        'OBS' as "classCode",
                                                                                       'EVN.CRT' as "moodCode"
                                                                                                    ),
                                                                                       xmlelement(
                                                                                                        "value",
                                                                                       xmlattributes(
                                                                                                            'PQ' as "xsi:type",
                                                                                       f_r_5 as "value",
                                                                                       f_r_5_unit as "unit"
                                                                                                        )
                                                                                                    ),
                                                                                       xmlelement(
                                                                                                        "interpretationCode",
                                                                                       xmlattributes(
                                                                                                            'H' as "code",
                                                                                       '2.16.840.1.113883.5.83' as "codeSystem"
                                                                                                        )
                                                                                                    )
                                                                                                )   
                                                      /* End observationRange */
                                                                                            )
                                                                               end,   
                                                    /* End referenceRange */
                                                                               case
                                                                                   when f_r_6 is not null then
                                                                                            xmlelement(
                                                                                                "outboundRelationship2",
                                                                                       xmlattributes(
                                                                                                    'PERT' as "typeCode"
                                                                                                ),
                                                                                       xmlelement(
                                                                                                "observation",
                                                                                       xmlattributes(
                                                                                                        'OBS' as "classCode",
                                                                                       'EVN' as "moodCode"
                                                                                                    ),
                                                                                       xmlelement(
                                                                                                        "code",
                                                                                       xmlattributes(
                                                                                                            '10' as "code",
                                                                                       '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem"
                                                                                       ,
                                                                                       '2.0' as "codeSystemVersion",
                                                                                       'comment' as "displayName"
                                                                                                        )
                                                                                                    ),
                                                                                       xmlelement(
                                                                                                        "value",
                                                                                       xmlattributes(
                                                                                                            'ED' as "xsi:type"
                                                                                                        ),
                                                                                                        f_r_6
                                                                                                    )
                                                                                                )   
                                                      /* End observation */
                                                                                            )
                                                                               end,   
                                                    /* End OutboundRelationship2 */
                                                                               case
                                                                                   when f_r_7 is not null then
                                                                                            xmlelement(
                                                                                                "outboundRelationship2",
                                                                                       xmlattributes(
                                                                                                    'REFR' as "typeCode"
                                                                                                ),
                                                                                       xmlelement(
                                                                                                "observation",
                                                                                       xmlattributes(
                                                                                                        'OBS' as "classCode",
                                                                                       'EVN' as "moodCode"
                                                                                                    ),
                                                                                       xmlelement(
                                                                                                        "code",
                                                                                       xmlattributes(
                                                                                                            '25' as "code",
                                                                                       '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem"
                                                                                       ,
                                                                                       '2.0' as "codeSystemVersion",
                                                                                       'moreInformationAvailable' as "displayName"
                                                                                                        )
                                                                                                    ),
                                                                                       gom_e2b_r3_get_bl_element(
                                                                                                        p_type  => 'BL',
                                                                                                        p_value => f_r_7
                                                                                                    )
                                                                                                )   
                                                      /* End observation */
                                                                                            )
                                                                               end  
                                                    /* End OutboundRelationship2 */
                                                                            )   
                                                  /* End of observation */
                                                                        )   
                                                /* End component */)
                                                                    from
                                                                        gom_e2br3_f_r
                                                                    where
                                                                            gom_e2br3_f_r.master_id = gom_e2br3_c.master_id
                                                                        and gom_e2br3_f_r.revision = gom_e2br3_c.revision
                                                                )
                                                            )   
                                        /* End organizer*/
                                                        )
                                                end,   

                                      /* End subjectOf2 */   
                                      /* ------------------ PRODUCTS -------------------------- */
                                            xmlelement(
                                                "subjectOf2",
                                                xmlattributes(
                                                    'SBJ' as "typeCode"
                                                ),
                                                xmlelement(
                                                "organizer",
                                                    xmlattributes(
                                                        'CATEGORY' as "classCode",
                                                        'EVN' as "moodCode"
                                                    ),
                                                    xmlelement(
                                                        "code",
                                                        xmlattributes(
                                                            '4' as "code",
                                                            '2.16.840.1.113883.3.989.2.1.1.20' as "codeSystem",
                                                            '2.0' as "codeSystemVersion",
                                                            'drugInformation' as "displayName"
                                                        )
                                                    ),
                                                    (
                                                        select
                                                            xmlagg(xmlelement(
                                                                "component",
                                                                   xmlattributes(
                                                                    'COMP' as "typeCode"
                                                                ),
                                                                   xmlelement(
                                                                "substanceAdministration",
                                                                   xmlattributes(
                                                                        'EVN' as "moodCode",
                                                                   'SBADM' as "classCode"
                                                                    ),
                                                                   xmlelement(
                                                                        "id",
                                                                   xmlattributes(
                                                                            gom_e2br3_g_k.uuid as "root"
                                                                        )
                                                                    ),   
                                                    /* INTERNAL PRODUCT ID */
                                                                   xmlelement(
                                                                        "consumable",
                                                                   xmlattributes(
                                                                            'CSM' as "typeCode"
                                                                        ),
                                                                   xmlelement(
                                                                        "instanceOfKind",
                                                                   xmlattributes(
                                                                                'INST' as "classCode"
                                                                            ),
                                                                   xmlelement(
                                                                                "kindOfProduct",
                                                                   xmlattributes(
                                                                                    'MMAT' as "classCode",
                                                                   'KIND' as "determinerCode"
                                                                                ),   
                                                          /* Enable to send WHODRUG codes - Future use */
                                                          /*
                                                          XMLELEMENT(  
                                                            "code",  
                                                            XMLATTRIBUTES(  
                                                              WHODRUG_ID AS "code",  
                                                              '2.16.840.1.113883.6.294'  AS "codeSystem",  -- WHODRUG 
                                                              WHODRUG_VERSION AS "codeSystemVersion" 
                                                            )  
                                                          ),  
                                                          */
                                                          -- Product name  
                                                                   case
                                                                       when gom_e2br3_g_k.id = p_primaryproductid
                                                                            and p_primaryproducttradename is not null then
                                                                                            xmlelement(
                                                                                                "name",
                                                                                                p_primaryproducttradename
                                                                                            )
                                                                       else
                                                                           xmlelement(
                                                                                                "name",
                                                                                                g_k_2_2
                                                                                            )
                                                                   end,
                                                                   case
                                                                       when p_primaryproductauthno is not null
                                                                            or g_k_3_2 is not null
                                                                            or g_k_3_1 is not null
                                                                            or g_k_3_3 is not null
                                                                            or fda_g_k_10_1 is not null then
                                                                                            xmlelement(
                                                                                                "asManufacturedProduct",
                                                                           xmlattributes(
                                                                                                    'MANU' as "classCode"
                                                                                                ),
                                                                           xmlelement(
                                                                                                    "subjectOf",
                                                                           xmlattributes(
                                                                                                        'SBJ' as "typeCode"
                                                                                                    ),
                                                                           xmlelement(
                                                                                                    "approval",
                                                                           xmlattributes(
                                                                                                            'CNTRCT' as "classCode",
                                                                           'EVN' as "moodCode"
                                                                                                        ),
                                                                           case
                                                                                                                when gom_e2br3_g_k.id = p_primaryproductid
                                                                                                                     and p_primaryproductauthno
                                                                                                                     is not null then
                                                                                                                    xmlelement(
                                                                                                                        "id",
                                                                                   xmlattributes(
                                                                                                                            p_primaryproductauthno
                                                                                                                            as "extension"
                                                                                                                            ,
                                                                                   '2.16.840.1.113883.3.989.2.1.3.4' as "root"
                                                                                                                        )  -- Local auth no.
                                                                                                                    )    
                                                                /* Use auth. no from record - not from primary product in submission */
                                                                                                                when g_k_3_1 is not null
                                                                                                                then
                                                                                                                    xmlelement(
                                                                                                                        "id",
                                                                                   xmlattributes(
                                                                                                                            g_k_3_1 as
                                                                                                                            "extension"
                                                                                                                            ,
                                                                                   '2.16.840.1.113883.3.989.2.1.3.4' as "root"
                                                                                                                        )  -- Local auth no.
                                                                                                                    )
                                                                           end,
                                                                           case
                                                                               when g_k_3_3 is not null then
                                                                                                                    xmlelement(
                                                                                                                        "holder",
                                                                                   xmlattributes(
                                                                                                                            'HLD' as "typeCode"
                                                                                                                        ),
                                                                                   xmlelement(
                                                                                                                        "role",
                                                                                   xmlattributes(
                                                                                                                                'HLD'
                                                                                                                                as "classCode"
                                                                                                                            ),
                                                                                   xmlelement(
                                                                                                                        "playingOrganization"
                                                                                                                        ,
                                                                                   xmlattributes(
                                                                                                                                    'ORG'
                                                                                                                                    as
                                                                                                                                    "classCode"
                                                                                                                                    ,
                                                                                   'INSTANCE' as "determinerCode"
                                                                                                                                ),
                                                                                   xmlelement(
                                                                                                                        "name",
                                                                                                                        g_k_3_3
                                                                                                                                )
                                                                                                                            )   
                                                                    /* End playingOrganization */
                                                                                                                        )   
                                                                  /* End role */
                                                                                                                    )
                                                                           end,   
                                                                /* End holder*/
                                                                           xmlelement(
                                                                                                            "author",
                                                                           xmlattributes(
                                                                                                                'AUT' as "typeCode"
                                                                                                            ),
                                                                           xmlelement(
                                                                                                            "territorialAuthority",
                                                                           xmlattributes(
                                                                                                                    'TERR' as "classCode"
                                                                                                                ),
                                                                           xmlelement(
                                                                                                            "territory",
                                                                           xmlattributes(
                                                                                                                        'NAT' as "classCode"
                                                                                                                        ,
                                                                           'INSTANCE' as "determinerCode"
                                                                                                                    ),
                                                                           xmlelement(
                                                                                                            "code",
                                                                           xmlattributes(
                                                                                                                            replace(g_k_3_2
                                                                                                                            , 'XI', l_xireplace
                                                                                                                            ) as "code"
                                                                                                                            ,
                                                                           '1.0.3166.1.2.2' as "codeSystem"
                                                                                                                        )
                                                                                                                    )
                                                                                                                )   
                                                                    /* End territory */
                                                                                                            )   
                                                                  /* End territorialAuthority */
                                                                                                        )   
                                                                /* End author */
                                                                                                    )   
                                                              /* End approval */
                                                                                                ),
                                                                           case
                                                                               when fda_g_k_10_1 is not null then
                                                                                                            xmlelement(
                                                                                                                "subjectOf",
                                                                                   xmlattributes(
                                                                                                                    'SBJ' as "typeCode"
                                                                                                                ),
                                                                                   xmlelement(
                                                                                                                "characteristic",
                                                                                   xmlattributes(
                                                                                                                        'OBS' as "classCode"
                                                                                                                        ,
                                                                                   'EVN' as "moodCode"
                                                                                                                    ),
                                                                                   xmlelement(
                                                                                                                        "code",
                                                                                   xmlattributes(
                                                                                                                            'C94031' as
                                                                                                                            "code",
                                                                                   '2.16.840.1.113883.3.26.1.1' as "codeSystem",
                                                                                   'FDA Specialized Product Category' as "displayName"
                                                                                                                        )
                                                                                                                    ),
                                                                                   xmlelement(
                                                                                                                        "value",
                                                                                   xmlattributes(
                                                                                                                            'CE' as "xsi:type"
                                                                                                                            ,
                                                                                   fda_g_k_10_1 as "code",
                                                                                   '2.16.840.1.113883.3.26.1.1' as "codeSystem"
                                                                                                                        )
                                                                                                                    )
                                                                                                                )
                                                                                                            )
                                                                           end
                                                            /* End subjectOf */
                                                                                            )
                                                                   end,   
                                                          /* End asManufacturedProduct */   

                                                          /* ------------- INGREDIENT ---------------*/

                                                                   (
                                                                                    select
                                                                                        xmlagg(xmlelement(
                                                                                            "ingredient",
                                                                                               xmlattributes('ACTI' as "classCode"),
                                                                                               case
                                                                                                   when g_k_2_3_r_3a is not null then
                                                                                                        xmlelement(
                                                                                                            "quantity",
                                                                                                       xmlelement(
                                                                                                                "numerator",
                                                                                                       xmlattributes(
                                                                                                                    g_k_2_3_r_3a as "value"
                                                                                                                    ,
                                                                                                       g_k_2_3_r_3b as "unit"
                                                                                                                )
                                                                                                            ),
                                                                                                       xmlelement(
                                                                                                                "denominator",
                                                                                                       xmlattributes(
                                                                                                                    '1' as "value"
                                                                                                                )
                                                                                                            )
                                                                                                        )
                                                                                               end,   
                                                                  /* End quantity */

                                                                                               xmlelement(
                                                                                                "ingredientSubstance",
                                                                                               xmlattributes(
                                                                                                    'MMAT' as "classCode",
                                                                                               'KIND' as "determinerCode"
                                                                                                ),			   
                                                                           /* TBD future use */  
                                                                           /*  XMLELEMENT("code", XMLATTRIBUTES(G_k_2_3_r_2b AS "code", 'TBD-Substance' AS "codeSystem", G_k_2_3_r_2a AS "codeSystemVersion")),	*/
                                                                                               xmlelement(
                                                                                                "name",
                                                                                                g_k_2_3_r_1
                                                                                                )
                                                                                            )   
                                                                    /* End ingredientSubstance */
                                                                                        )   
                                                                /* End ingredient */)
                                                                                    from
                                                                                        gom_e2br3_g_k_2_3_r
                                                                                    where
                                                                                            gom_e2br3_g_k_2_3_r.master_id = gom_e2br3_g_k.master_id
                                                                                        and gom_e2br3_g_k_2_3_r.revision = gom_e2br3_g_k.revision
                                                                                        and gom_e2br3_g_k_2_3_r.product_id = gom_e2br3_g_k.id
                                                                                ),
                                                          /*FDA G.k.12.r block*/
                                                                   case
                                                                       when gom_e2br3_g_k_device.gom_e2br3_g_k_device_id is not null then
                                                                                            xmlelement(
                                                                                                "part",
                                                                           xmlattributes(
                                                                                                    'PART' as "classCode"
                                                                                                ),
                                                                           xmlelement(
                                                                                                "partProduct",
                                                                           xmlattributes(
                                                                                                        'DEV' as "classCode",
                                                                           'KIND' as "determinerCode"
                                                                                                    ),
                                                                  /*FDA.G.k.12.r.6 Device Product Code*/
                                                                           xmlelement(
                                                                                                        "code",
                                                                           xmlattributes(
                                                                                                            b_4_k_20_fda_3 as "code",
                                                                           '2.16.840.1.113883.3.26.1.1' as "codeSystem"
                                                                                                        )
                                                                                                    ),
                                                                  /*FDA.G.k.12.r.4 Device Brand Name*/
                                                                           xmlelement(
                                                                                                        "name",
                                                                                                        b_4_k_20_fda_1
                                                                                                    ),
                                                                  /*FDA.G.k.12.r.5 Common Device Name*/
                                                                           xmlelement(
                                                                                                        "name",
                                                                                                        g_k_2_2
                                                                                                    ),
                                                                  /*Manufacture information*/
                                                                           xmlelement(
                                                                                                        "asManufacturedProduct",
                                                                           xmlattributes('MANU' as "classCode"),
                                                                           xmlelement(
                                                                                                            "manufacturerOrganization"
                                                                                                            ,
                                                                           xmlattributes(
                                                                                                                'ORG' as "classCode",
                                                                           'INSTANCE' as "determinerCode"
                                                                                                            ),
                                                                           xmlelement(
                                                                                                                "name",
                                                                                                                b_4_k_20_fda_4a
                                                                                                            ),
                                                                           xmlelement(
                                                                                                                "addr",
                                                                           xmlelement(
                                                                                                                    "streetAddressLine"
                                                                                                                    ,
                                                                                                                    b_4_k_20_fda_4b
                                                                                                                ),
                                                                           xmlelement(
                                                                                                                    "city",
                                                                                                                    b_4_k_20_fda_4c
                                                                                                                ),
                                                                           xmlelement(
                                                                                                                    "state",
                                                                                                                    b_4_k_20_fda_4d
                                                                                                                ),
                                                                           xmlelement(
                                                                                                                    "country",
                                                                                                                    b_4_k_20_fda_4e
                                                                                                                )
                                                                                                            )
                                                                                                        ),
                                                                     /*FDA.G.k.12.r.1 Malfunction*/
                                                                           xmlelement(
                                                                                                            "subjectOf",
                                                                           xmlattributes(
                                                                                                                'SBJ' as "typeCode"
                                                                                                            ),
                                                                           xmlelement(
                                                                                                            "characteristic",
                                                                           xmlattributes(
                                                                                                                    'OBS' as "classCode"
                                                                                                                    ,
                                                                           'EVN' as "moodCode"
                                                                                                                ),
                                                                           xmlelement(
                                                                                                                    "code",
                                                                           xmlattributes(
                                                                                                                        'C54026' as "code"
                                                                                                                        ,
                                                                           '2.16.840.1.113883.3.26.1.1' "codeSystem",
                                                                           'Malfunction' as "displayName"
                                                                                                                    )
                                                                                                                ),
                                                                           gom_e2b_r3_get_bl_element(
                                                                                                                    p_type  => 'BL',
                                                                                                                    p_value => fda_g_k_12_r_1
                                                                                                                )
                                                                                                            )
                                                                                                        ),
                                                                     /*FDA.G.k.12.r.3.r Device Problem Code*/
                                                                           (
                                                                                                            select
                                                                                                                xmlagg(xmlelement(
                                                                                                                    "subjectOf",
                                                                                                                       xmlattributes(
                                                                                                                        'SBJ' as "typeCode"
                                                                                                                    ),
                                                                                                                       xmlelement(
                                                                                                                    "characteristic",
                                                                                                                       xmlattributes(
                                                                                                                            'OBS' as "classCode"
                                                                                                                            ,
                                                                                                                       'EVN' as "moodCode"
                                                                                                                        ),
                                                                                                                       xmlelement(
                                                                                                                            "code",
                                                                                                                       xmlattributes(
                                                                                                                                'C54451'
                                                                                                                                as "code"
                                                                                                                                ,
                                                                                                                       '2.16.840.1.113883.3.26.1.1'
                                                                                                                       "codeSystem",
                                                                                                                       'Device Problem Code'
                                                                                                                       as "displayName"
                                                                                                                            )
                                                                                                                        ),
                                                                                                                       xmlelement(
                                                                                                                            "value",
                                                                                                                       xmlattributes(
                                                                                                                                'CE' as
                                                                                                                                "xsi:type"
                                                                                                                                ,
                                                                                                                       b_4_k_20_fda_19_1b
                                                                                                                       as "code",
                                                                                                                       '2.16.840.1.113883.3.26.1.1'
                                                                                                                       as "codeSystem"
                                                                                                                            )
                                                                                                                        )
                                                                                                                    )
                                                                                                                ))
                                                                                                            from
                                                                                                                gom_e2bfda_b_4_k_20_fda_19_r
                                                                                                            where
                                                                                                                gom_e2bfda_b_4_k_20_fda_19_r.product_id = gom_e2bfda_b_4_k_20.product_id
                                                                                                        ),
                                                                     /*FDA G.K.12.r.8 Device Usage*/
                                                                           xmlelement(
                                                                                                            "subjectOf",
                                                                           xmlattributes(
                                                                                                                'SBJ' as "typeCode"
                                                                                                            ),
                                                                           xmlelement(
                                                                                                            "characteristic",
                                                                           xmlattributes(
                                                                                                                    'OBS' as "classCode"
                                                                                                                    ,
                                                                           'EVN' as "moodCode"
                                                                                                                ),
                                                                           xmlelement(
                                                                                                                    "code",
                                                                           xmlattributes(
                                                                                                                        'C54595' as "code"
                                                                                                                        ,
                                                                           '2.16.840.1.113883.3.989.2.1.1.19' "codeSystem",
                                                                           'Device Usage' as "displayName"
                                                                                                                    )
                                                                                                                ),
                                                                           xmlelement(
                                                                                                                    "value",
                                                                           xmlattributes(
                                                                                                                        'CE' as "xsi:type"
                                                                                                                        ,
                                                                           b_4_k_20_fda_15 as "code",
                                                                           '2.16.840.1.113883.3.989.5.1.2.1.1.4' as "codeSystem"
                                                                                                                    )
                                                                                                                )
                                                                                                            )
                                                                                                        ),
                                                                     /*FDA.G.k.12.r.11.r Remedial Action Initiated - should be repeatable*/
                                                                           (
                                                                                                            select
                                                                                                                xmlagg(xmlelement(
                                                                                                                    "subjectOf",
                                                                                                                       xmlattributes(
                                                                                                                        'SBJ' as "typeCode"
                                                                                                                    ),
                                                                                                                       xmlelement(
                                                                                                                    "characteristic",
                                                                                                                       xmlattributes(
                                                                                                                            'OBS' as "classCode"
                                                                                                                            ,
                                                                                                                       'EVN' as "moodCode"
                                                                                                                        ),
                                                                                                                       xmlelement(
                                                                                                                            "code",
                                                                                                                       xmlattributes(
                                                                                                                                'C54594'
                                                                                                                                as "code"
                                                                                                                                ,
                                                                                                                       '2.16.840.1.113883.3.26.1.1'
                                                                                                                       "codeSystem",
                                                                                                                       'Remedial Action Initiated'
                                                                                                                       as "displayName"
                                                                                                                            )
                                                                                                                        ),
                                                                                                                       xmlelement(
                                                                                                                            "value",
                                                                                                                       xmlattributes(
                                                                                                                                'CE' as
                                                                                                                                "xsi:type"
                                                                                                                                ,
                                                                                                                       b as "code",
                                                                                                                       '2.16.840.1.113883.3.989.5.1.2.1.1.3'
                                                                                                                       as "codeSystem"
                                                                                                                            )
                                                                                                                        )
                                                                                                                    )
                                                                                                                ))
                                                                                                            from
                                                                                                                (
                                                                                                                    select
                                                                                                                        to_char(lv_numval1
                                                                                                                        ) b,
                                                                                                                        lv_charval1         c
                                                                                                                    from
                                                                                                                        gom_lv
                                                                                                                    where
                                                                                                                        lv_refid = 115214
                                                                                                                )
                                                                                                            where
                                                                                                                b in(
                                                                                                                    select
                                                                                                                        regexp_substr
                                                                                                                        (fda_g_k_12_r_11_r
                                                                                                                        , '[^:]+', 1,
                                                                                                                        level)
                                                                                                                    from
                                                                                                                        dual
                                                                                                                    connect by
                                                                                                                        regexp_substr
                                                                                                                        (fda_g_k_12_r_11_r
                                                                                                                        , '[^:]+', 1,
                                                                                                                        level) is not
                                                                                                                        null
                                                                                                                )
                                                                                                        ),
                                                                     /*FDA.G.k.12.r.2.r If follow-up, what type? - should be repeatable*/
                                                                           (
                                                                                                            select
                                                                                                                xmlagg(xmlelement(
                                                                                                                    "subjectOf",
                                                                                                                       xmlattributes(
                                                                                                                        'SBJ' as "typeCode"
                                                                                                                    ),
                                                                                                                       xmlelement(
                                                                                                                    "characteristic",
                                                                                                                       xmlattributes(
                                                                                                                            'OBS' as "classCode"
                                                                                                                            ,
                                                                                                                       'EVN' as "moodCode"
                                                                                                                        ),
                                                                                                                       xmlelement(
                                                                                                                            "code",
                                                                                                                       xmlattributes(
                                                                                                                                'C54592'
                                                                                                                                as "code"
                                                                                                                                ,
                                                                                                                       '2.16.840.1.113883.3.26.1.1'
                                                                                                                       "codeSystem",
                                                                                                                       'Type of Follow Up Report'
                                                                                                                       as "displayName"
                                                                                                                            )
                                                                                                                        ),
                                                                                                                       xmlelement(
                                                                                                                            "value",
                                                                                                                       xmlattributes(
                                                                                                                                'CE' as
                                                                                                                                "xsi:type"
                                                                                                                                ,
                                                                                                                       b as "code",
                                                                                                                       '2.16.840.1.113883.3.989.5.1.2.1.1.5'
                                                                                                                       as "codeSystem"
                                                                                                                            )
                                                                                                                        )
                                                                                                                    )
                                                                                                                ))
                                                                                                            from
                                                                                                                (
                                                                                                                    select
                                                                                                                        to_char(lv_numval1
                                                                                                                        ) b,
                                                                                                                        lv_charval1         c
                                                                                                                    from
                                                                                                                        gom_lv
                                                                                                                    where
                                                                                                                        lv_refid = 115164
                                                                                                                )
                                                                                                            where
                                                                                                                b in(
                                                                                                                    select
                                                                                                                        regexp_substr
                                                                                                                        (fda_g_k_12_r_2_r
                                                                                                                        , '[^:]+', 1,
                                                                                                                        level)
                                                                                                                    from
                                                                                                                        dual
                                                                                                                    connect by
                                                                                                                        regexp_substr
                                                                                                                        (fda_g_k_12_r_2_r
                                                                                                                        , '[^:]+', 1,
                                                                                                                        level) is not
                                                                                                                        null
                                                                                                                )
                                                                                                        ),
                                                                     /*FDA.G.k.12.r.10 Device Operator*/
                                                                           xmlelement(
                                                                                                            "subjectOf",
                                                                           xmlattributes(
                                                                                                                'SBJ' as "typeCode"
                                                                                                            ),
                                                                           xmlelement(
                                                                                                            "characteristic",
                                                                           xmlattributes(
                                                                                                                    'OBS' as "classCode"
                                                                                                                    ,
                                                                           'EVN' as "moodCode"
                                                                                                                ),
                                                                           xmlelement(
                                                                                                            "code",
                                                                           xmlattributes(
                                                                                                                        dev_operator_at_event
                                                                                                                        as "code",
                                                                           '2.16.840.1.113883.3.989.5.1.2.1.1.6' "codeSystem"
                                                                                                                    )
                                                                                                                )
                                                                                                            )
                                                                                                        )
                                                                                                    ),
                                                                  /*FDA.G.K.12.r.9  Device Lot number*/
                                                                           xmlelement(
                                                                                                        "instanceOfKind",
                                                                           xmlattributes(
                                                                                                            'INST' as "classCode"
                                                                                                        ),
                                                                           xmlelement(
                                                                                                        "productInstanceInstance",
                                                                           xmlattributes(
                                                                                                                'MMAT' as "classCode"
                                                                                                                ,
                                                                           'INSTANCE' as "determinerCode"
                                                                                                            ),
                                                                           xmlelement(
                                                                                                        "lotNumberText",
                                                                                                        lot_batch_num
                                                                                                            )
                                                                                                        )
                                                                                                    )
                                                                                                )
                                                                                            )
                                                                   end
                                                                            ),   
                                                        /* End kindOfProduct */
                                                                   case
                                                                       when g_k_2_4 is not null then
                                                                                        xmlelement(
                                                                                            "subjectOf",
                                                                           xmlattributes(
                                                                                                'SBJ' as "typeCode"
                                                                                            ),
                                                                           xmlelement(
                                                                                            "productEvent",
                                                                           xmlattributes(
                                                                                                    'ACT' as "classCode",
                                                                           'EVN' as "moodCode"
                                                                                                ),
                                                                           xmlelement(
                                                                                                    "code",
                                                                           xmlattributes(
                                                                                                        '1' as "code",
                                                                           '2.16.840.1.113883.3.989.2.1.1.18' as "codeSystem",
                                                                           '2.0' as "codeSystemVersion",
                                                                           'retailSupply' as "displayName"
                                                                                                    )
                                                                                                ),
                                                                           xmlelement(
                                                                                                    "performer",
                                                                           xmlattributes(
                                                                                                        'PRF' as "typeCode"
                                                                                                    ),
                                                                           xmlelement(
                                                                                                    "assignedEntity",
                                                                           xmlattributes(
                                                                                                            'ASSIGNED' as "classCode"
                                                                                                        ),
                                                                           xmlelement(
                                                                                                    "representedOrganization",
                                                                           xmlattributes(
                                                                                                                'ORG' as "classCode",
                                                                           'INSTANCE' as "determinerCode"
                                                                                                            ),
                                                                           xmlelement(
                                                                                                    "addr",
                                                                           xmlelement(
                                                                                                                    "country",
                                                                           replace(g_k_2_4, 'XI', l_xireplace)
                                                                                                                )
                                                                                                            )   
                                                                  /* End addr */
                                                                                                        )   
                                                                /* End representedOrganization */
                                                                                                    )   
                                                              /* End assignedEntity */
                                                                                                )   
                                                            /* End performer */
                                                                                            )   
                                                          /* End productEvent */
                                                                                        )
                                                                   end  
                                                        /*End subjectOf */
                                                                        )   
                                                      /* End instanceOfKind */
                                                                    ),   
                                                    /* End consumable */
                                                                   (
                                                                        select
                                                                            xmlagg(xmlconcat(
                                                                                xmlelement("outboundRelationship1",
                                                                                           xmlattributes('SAS' as "typeCode"),
                                                                                           xmlelement(
                                                                                    "pauseQuantity",
                                                                                           xmlattributes(
                                                                                        g_k_9_i_3_1a as "value",
                                                                                           g_k_9_i_3_1b as "unit"
                                                                                    )
                                                                                ),
                                                                                           xmlelement(
                                                                                    "actReference",
                                                                                           xmlattributes(
                                                                                        'OBS' as "classCode",
                                                                                           'EVN' as "moodCode"
                                                                                    ),
                                                                                           xmlelement(
                                                                                    "id",
                                                                                           xmlattributes(
                                                                                            uuid as "root"
                                                                                        )
                                                                                    )   
                                                                  /* EVENT ID */
                                                                                )   
                                                                /* End actReference */),   
                                                            /* End outboundRelationship1 */
                                                                                xmlelement("outboundRelationship1",
                                                                                           xmlattributes('SAE' as "typeCode"),
                                                                                           xmlelement(
                                                                                                                                                          "pauseQuantity"
                                                                                                                                                          ,
                                                                                           xmlattributes(
                                                                                                                                                              g_k_9_i_3_2a
                                                                                                                                                              as
                                                                                                                                                              "value"
                                                                                                                                                              ,
                                                                                           g_k_9_i_3_2b as "unit"
                                                                                                                                                          )
                                                                                                                                                      )
                                                                                                                                                      ,
                                                                                           xmlelement(
                                                                                                                                                          "actReference"
                                                                                                                                                          ,
                                                                                           xmlattributes(
                                                                                                                                                              'OBS'
                                                                                                                                                              as
                                                                                                                                                              "classCode"
                                                                                                                                                              ,
                                                                                           'EVN' as "moodCode"
                                                                                                                                                          )
                                                                                                                                                          ,
                                                                                           xmlelement(
                                                                                                                                                          "id"
                                                                                                                                                          ,
                                                                                           xmlattributes(
                                                                                                                                                                  uuid
                                                                                                                                                                  as
                                                                                                                                                                  "root"
                                                                                                                                                              )
                                                                                                                                                          )   
                                                                  /* EVENT ID */
                                                                                                                                                      )   
                                                                /* End actReference */)   
                                                            /* End outboundRelationship1 */
                                                                            ))   
                                                        /* End XMLCONCAT */
                                                                        from
                                                                            (
                                                                                select distinct
                                                                                    g_k_9_i_3_1a,
                                                                                    g_k_9_i_3_1b,
                                                                                    g_k_9_i_3_2a,
                                                                                    g_k_9_i_3_2b,
                                                                                    events.uuid uuid
                                                                                from
                                                                                         gom_e2br3_g_k_9_i
                                                                                    join gom_e2br3_e events on events.master_id = gom_e2br3_g_k_9_i.master_id
                                                                                                               and events.revision = gom_e2br3_g_k_9_i.revision
                                                                                                               and events.id = gom_e2br3_g_k_9_i.event_id
                                                                                where
                                                                                        gom_e2br3_g_k_9_i.master_id = gom_e2br3_g_k.master_id
                                                                                    and gom_e2br3_g_k_9_i.revision = gom_e2br3_g_k.revision
                                                                                    and gom_e2br3_g_k_9_i.product_id = gom_e2br3_g_k.id
                                                                            )
                                                                    ),
                                                                   case
                                                                       when g_k_2_5 = 'true' then
                                                                                xmlelement(   --HLP-7292
                                                                                    "outboundRelationship2",
                                                                           xmlattributes(
                                                                                        'PERT' as "typeCode"
                                                                                    ),
                                                                           xmlelement(
                                                                                    "observation",
                                                                           xmlattributes(
                                                                                            'OBS' as "classCode",
                                                                           'EVN' as "moodCode"
                                                                                        ),
                                                                           xmlelement(
                                                                                            "code",
                                                                           xmlattributes(
                                                                                                '6' as "code",
                                                                           '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                                           '2.0' as "codeSystemVersion",
                                                                           'blinded' as "displayName"
                                                                                            )
                                                                                        ),
                                                                           gom_e2b_r3_get_bl_element(
                                                                                            p_type  => 'BL',
                                                                                            p_value => g_k_2_5
                                                                                        )
                                                                                    )   
                                                      /* End observation */
                                                                                )
                                                                   end,   

                                                    /* End outboundRelationship2 */   
                                                    /* ------------------------ DOSE ------------------------------- */
                                                                   (
                                                                        select
                                                                            xmlagg(xmlelement(
                                                                                "outboundRelationship2",
                                                                                   xmlattributes(
                                                                                    'COMP' as "typeCode"
                                                                                ),
                                                                                   xmlelement(
                                                                                "substanceAdministration",
                                                                                   xmlattributes(
                                                                                        'SBADM' as "classCode",
                                                                                   'EVN' as "moodCode"
                                                                                    ),
                                                                                   case
                                                                                       when g_k_4_r_8 is not null then
                                                                                                xmlelement(
                                                                                                    "text",
                                                                                                    g_k_4_r_8
                                                                                                )
                                                                                   end,   

                                                             /* ------- Start effective time block - OBS various scenarios / combinations with different logic - see ICH impl. -guide*/     
															 -- CUST-375   

                                                             -- Number of Units in the Interval (G.K.4.R.2)  
                                                             -- Definition of the Time Interval Unit (G.K.4.R.3)  
                                                             -- Duration of Drug Administration (number) (G.K.4.R.6a)  
                                                             -- Duration of Drug Administration (unit) (G.K.4.R.6b)  
                                                             -- Date and Time of Start of Drug (G.K.4.R.4)  
                                                             -- Date and Time of Last Administration (G.K.4.R.5)  

                                                        -- Only Duration of Drug Administration is populated
                                                                                   case
                                                                                            when g_k_4_r_2 is null
                                                                                                 and g_k_4_r_4 is null
                                                                                                 and g_k_4_r_5 is null
                                                                                                 and g_k_4_r_6a is not null then
                                                                                                xmlelement(
                                                                                                    "effectiveTime",
                                                                                           xmlattributes(
                                                                                                        'IVL_TS' as "xsi:type"
                                                                                                    ),
                                                                                           xmlelement(
                                                                                                    "width",
                                                                                           xmlattributes(
                                                                                                            g_k_4_r_6a as "value",
                                                                                           g_k_4_r_6b as "unit"
                                                                                                        )
                                                                                                    )
                                                                                                )

                                                        -- Only "Date and Time of Start of Drug" or "Date and Time of Last Administration" is populated --  
                                                                                            when g_k_4_r_2 is null
                                                                                                 and(g_k_4_r_4 is not null
                                                                                                     or g_k_4_r_5 is not null)
                                                                                                 and g_k_4_r_6a is null then
                                                                                                xmlelement(
                                                                                                    "effectiveTime",
                                                                                           xmlattributes('IVL_TS' as "xsi:type"),
                                                                                           decode(
                                                                                                        gom_e2b_r3_is_null_flavor(g_k_4_r_4
                                                                                                        ),
                                                                                                        null,
                                                                                                        null,
                                                                                                        1,
                                                                                                        xmlelement("low",
                                                                                                                   xmlattributes(g_k_4_r_4
                                                                                                                   as "nullFlavor")),
                                                                                                        xmlelement("low",
                                                                                                                   xmlattributes(g_k_4_r_4
                                                                                                                   as "value"))
                                                                                                    ),
                                                                                           decode(
                                                                                                        gom_e2b_r3_is_null_flavor(g_k_4_r_5
                                                                                                        ),
                                                                                                        null,
                                                                                                        null,
                                                                                                        1,
                                                                                                        xmlelement("high",
                                                                                                                   xmlattributes(g_k_4_r_5
                                                                                                                   as "nullFlavor")),
                                                                                                        xmlelement("high",
                                                                                                                   xmlattributes(g_k_4_r_5
                                                                                                                   as "value"))
                                                                                                    )
                                                                                                )

                                                        -- Only period is populated --  
                                                                                            when g_k_4_r_2 is not null
                                                                                                 and g_k_4_r_4 is null
                                                                                                 and g_k_4_r_5 is null
                                                                                                 and g_k_4_r_6a is null then
                                                                                                xmlelement(
                                                                                                    "effectiveTime",
                                                                                           xmlattributes(
                                                                                                        'PIVL_TS' as "xsi:type"
                                                                                                    ),
                                                                                           xmlelement(
                                                                                                    "period",
                                                                                           xmlattributes(
                                                                                                            g_k_4_r_2 as "value",
                                                                                           g_k_4_r_3 as "unit"
                                                                                                        )
                                                                                                    )
                                                                                                )  

                                                        -- Only period and duration of Drug Administration is populated --  
                                                                                            when g_k_4_r_2 is not null
                                                                                                 and g_k_4_r_4 is null
                                                                                                 and g_k_4_r_5 is null
                                                                                                 and g_k_4_r_6a is not null then
                                                                                                xmlelement(
                                                                                                    "effectiveTime",
                                                                                           xmlattributes('SXPR_TS' as "xsi:type"),
                                                                                           xmlelement(
                                                                                                        "comp",
                                                                                           xmlattributes(
                                                                                                            'PIVL_TS' as "xsi:type"
                                                                                                        ),
                                                                                           xmlelement(
                                                                                                        "period",
                                                                                           xmlattributes(
                                                                                                                g_k_4_r_2 as "value",
                                                                                           g_k_4_r_3 as "unit"
                                                                                                            )
                                                                                                        )
                                                                                                    ),
                                                                                           xmlelement(
                                                                                                        "comp",
                                                                                           xmlattributes(
                                                                                                            'IVL_TS' as "xsi:type",
                                                                                           'A' as "operator"
                                                                                                        ),
                                                                                           xmlelement(
                                                                                                        "width",
                                                                                           xmlattributes(
                                                                                                                g_k_4_r_6a as "value"
                                                                                                                ,
                                                                                           g_k_4_r_6b as "unit"
                                                                                                            )
                                                                                                        )
                                                                                                    )
                                                                                                )

                                                        -- Both start or stop and unit definition is available - period is populated and duration is not populated  
                                                                                            when g_k_4_r_2 is not null
                                                                                                 and(g_k_4_r_4 is not null
                                                                                                     or g_k_4_r_5 is not null)
                                                                                                 and g_k_4_r_6a is null then
                                                                                                xmlelement(
                                                                                                    "effectiveTime",
                                                                                           xmlattributes('SXPR_TS' as "xsi:type"),
                                                                                           xmlelement(
                                                                                                        "comp",
                                                                                           xmlattributes(
                                                                                                            'PIVL_TS' as "xsi:type"
                                                                                                        ),
                                                                                           xmlelement(
                                                                                                        "period",
                                                                                           xmlattributes(
                                                                                                                g_k_4_r_2 as "value",
                                                                                           g_k_4_r_3 as "unit"
                                                                                                            )
                                                                                                        )
                                                                                                    ),
                                                                                           xmlelement(
                                                                                                        "comp",
                                                                                           xmlattributes(
                                                                                                            'IVL_TS' as "xsi:type",
                                                                                           'A' as "operator"
                                                                                                        ),
                                                                                           decode(
                                                                                                            gom_e2b_r3_is_null_flavor
                                                                                                            (g_k_4_r_4),
                                                                                                            null,
                                                                                                            null,
                                                                                                            1,
                                                                                                            xmlelement("low",
                                                                                                                       xmlattributes(
                                                                                                                       g_k_4_r_4 as "nullFlavor"
                                                                                                                       )),
                                                                                                            xmlelement("low",
                                                                                                                       xmlattributes(
                                                                                                                       g_k_4_r_4 as "value"
                                                                                                                       ))
                                                                                                        ),
                                                                                           decode(
                                                                                                            gom_e2b_r3_is_null_flavor
                                                                                                            (g_k_4_r_5),
                                                                                                            null,
                                                                                                            null,
                                                                                                            1,
                                                                                                            xmlelement("high",
                                                                                                                       xmlattributes(
                                                                                                                       g_k_4_r_5 as "nullFlavor"
                                                                                                                       )),
                                                                                                            xmlelement("high",
                                                                                                                       xmlattributes(
                                                                                                                       g_k_4_r_5 as "value"
                                                                                                                       ))
                                                                                                        )
                                                                                                    )
                                                                                                )

                                                        -- Dose not available, either start and stop is available + duration is avaialble        
                                                                                            when g_k_4_r_2 is null
                                                                                                 and(decode(g_k_4_r_4, null, 0, 1) + decode
                                                                                                 (g_k_4_r_5, null, 0, 1) = 1)
                                                                                                 and g_k_4_r_6a is not null then
                                                                                                xmlelement(
                                                                                                    "effectiveTime",
                                                                                           xmlattributes('IVL_TS' as "xsi:type"),
                                                                                           decode(
                                                                                                        gom_e2b_r3_is_null_flavor(g_k_4_r_4
                                                                                                        ),
                                                                                                        null,
                                                                                                        null,
                                                                                                        1,
                                                                                                        xmlelement("low",
                                                                                                                   xmlattributes(g_k_4_r_4
                                                                                                                   as "nullFlavor")),
                                                                                                        xmlelement("low",
                                                                                                                   xmlattributes(g_k_4_r_4
                                                                                                                   as "value"))
                                                                                                    ),
                                                                                           xmlelement(
                                                                                                        "width",
                                                                                           xmlattributes(
                                                                                                            g_k_4_r_6a as "value",
                                                                                           g_k_4_r_6b as "unit"
                                                                                                        )
                                                                                                    ),
                                                                                           decode(
                                                                                                        gom_e2b_r3_is_null_flavor(g_k_4_r_5
                                                                                                        ),
                                                                                                        null,
                                                                                                        null,
                                                                                                        1,
                                                                                                        xmlelement("high",
                                                                                                                   xmlattributes(g_k_4_r_5
                                                                                                                   as "nullFlavor")),
                                                                                                        xmlelement("high",
                                                                                                                   xmlattributes(g_k_4_r_5
                                                                                                                   as "value"))
                                                                                                    )
                                                                                                )

                                                        -- Start, stop, duration is populated and period is not populated
                                                                                            when g_k_4_r_2 is null
                                                                                                 and g_k_4_r_4 is not null
                                                                                                 and g_k_4_r_5 is not null
                                                                                                 and g_k_4_r_6a is not null then
                                                                                                xmlelement(
                                                                                                    "effectiveTime",
                                                                                           xmlattributes('SXPR_TS' as "xsi:type"),
                                                                                           xmlelement(
                                                                                                        "comp",
                                                                                           xmlattributes('IVL_TS' as "xsi:type"),
                                                                                           decode(
                                                                                                            gom_e2b_r3_is_null_flavor
                                                                                                            (g_k_4_r_4),
                                                                                                            1,
                                                                                                            xmlelement("low",
                                                                                                                       xmlattributes(
                                                                                                                       g_k_4_r_4 as "nullFlavor"
                                                                                                                       )),
                                                                                                            xmlelement("low",
                                                                                                                       xmlattributes(
                                                                                                                       g_k_4_r_4 as "value"
                                                                                                                       ))
                                                                                                        ),
                                                                                           decode(
                                                                                                            gom_e2b_r3_is_null_flavor
                                                                                                            (g_k_4_r_5),
                                                                                                            1,
                                                                                                            xmlelement("high",
                                                                                                                       xmlattributes(
                                                                                                                       g_k_4_r_5 as "nullFlavor"
                                                                                                                       )),
                                                                                                            xmlelement("high",
                                                                                                                       xmlattributes(
                                                                                                                       g_k_4_r_5 as "value"
                                                                                                                       ))
                                                                                                        )
                                                                                                    ),
                                                                                           xmlelement(
                                                                                                        "comp",
                                                                                           xmlattributes(
                                                                                                            'IVL_TS' as "xsi:type",
                                                                                           'A' as "operator"
                                                                                                        ),
                                                                                           xmlelement(
                                                                                                        "width",
                                                                                           xmlattributes(
                                                                                                                g_k_4_r_6a as "value"
                                                                                                                ,
                                                                                           g_k_4_r_6b as "unit"
                                                                                                            )
                                                                                                        )
                                                                                                    )
                                                                                                )  

                                                        -- either start and stop is available + duration is avaialble + period is populated
                                                                                            when g_k_4_r_2 is not null
                                                                                                 and(decode(g_k_4_r_4, null, 0, 1) + decode
                                                                                                 (g_k_4_r_5, null, 0, 1) = 1)
                                                                                                 and g_k_4_r_6a is not null then
                                                                                                xmlelement(
                                                                                                    "effectiveTime",
                                                                                           xmlattributes('SXPR_TS' as "xsi:type"),
                                                                                           xmlelement(
                                                                                                        "comp",
                                                                                           xmlattributes(
                                                                                                            'PIVL_TS' as "xsi:type"
                                                                                                        ),
                                                                                           xmlelement(
                                                                                                        "period",
                                                                                           xmlattributes(
                                                                                                                g_k_4_r_2 as "value",
                                                                                           g_k_4_r_3 as "unit"
                                                                                                            )
                                                                                                        )
                                                                                                    ),
                                                                                           xmlelement(
                                                                                                        "comp",
                                                                                           xmlattributes(
                                                                                                            'IVL_TS' as "xsi:type",
                                                                                           'A' as "operator"
                                                                                                        ),
                                                                                           decode(
                                                                                                            gom_e2b_r3_is_null_flavor
                                                                                                            (g_k_4_r_4),
                                                                                                            null,
                                                                                                            null,
                                                                                                            1,
                                                                                                            xmlelement("low",
                                                                                                                       xmlattributes(
                                                                                                                       g_k_4_r_4 as "nullFlavor"
                                                                                                                       )),
                                                                                                            xmlelement("low",
                                                                                                                       xmlattributes(
                                                                                                                       g_k_4_r_4 as "value"
                                                                                                                       ))
                                                                                                        ),
                                                                                           xmlelement(
                                                                                                            "width",
                                                                                           xmlattributes(
                                                                                                                g_k_4_r_6a as "value"
                                                                                                                ,
                                                                                           g_k_4_r_6b as "unit"
                                                                                                            )
                                                                                                        ),
                                                                                           decode(
                                                                                                            gom_e2b_r3_is_null_flavor
                                                                                                            (g_k_4_r_5),
                                                                                                            null,
                                                                                                            null,
                                                                                                            1,
                                                                                                            xmlelement("high",
                                                                                                                       xmlattributes(
                                                                                                                       g_k_4_r_5 as "nullFlavor"
                                                                                                                       )),
                                                                                                            xmlelement("high",
                                                                                                                       xmlattributes(
                                                                                                                       g_k_4_r_5 as "value"
                                                                                                                       ))
                                                                                                        )
                                                                                                    )
                                                                                                )       

                                                        -- Start, stop, duration is populated and period is not populated
                                                                                            when g_k_4_r_2 is not null
                                                                                                 and g_k_4_r_4 is not null
                                                                                                 and g_k_4_r_5 is not null
                                                                                                 and g_k_4_r_6a is not null then
                                                                                                xmlelement(
                                                                                                    "effectiveTime",
                                                                                           xmlattributes('SXPR_TS' as "xsi:type"),
                                                                                           xmlelement(
                                                                                                        "comp",
                                                                                           xmlattributes(
                                                                                                            'PIVL_TS' as "xsi:type"
                                                                                                        ),
                                                                                           xmlelement(
                                                                                                        "period",
                                                                                           xmlattributes(
                                                                                                                g_k_4_r_2 as "value",
                                                                                           g_k_4_r_3 as "unit"
                                                                                                            )
                                                                                                        )
                                                                                                    ),
                                                                                           xmlelement(
                                                                                                        "comp",
                                                                                           xmlattributes(
                                                                                                            'IVL_TS' as "xsi:type",
                                                                                           'A' as "operator"
                                                                                                        ),
                                                                                           decode(
                                                                                                            gom_e2b_r3_is_null_flavor
                                                                                                            (g_k_4_r_4),
                                                                                                            1,
                                                                                                            xmlelement("low",
                                                                                                                       xmlattributes(
                                                                                                                       g_k_4_r_4 as "nullFlavor"
                                                                                                                       )),
                                                                                                            xmlelement("low",
                                                                                                                       xmlattributes(
                                                                                                                       g_k_4_r_4 as "value"
                                                                                                                       ))
                                                                                                        ),
                                                                                           decode(
                                                                                                            gom_e2b_r3_is_null_flavor
                                                                                                            (g_k_4_r_5),
                                                                                                            1,
                                                                                                            xmlelement("high",
                                                                                                                       xmlattributes(
                                                                                                                       g_k_4_r_5 as "nullFlavor"
                                                                                                                       )),
                                                                                                            xmlelement("high",
                                                                                                                       xmlattributes(
                                                                                                                       g_k_4_r_5 as "value"
                                                                                                                       ))
                                                                                                        )
                                                                                                    ),
                                                                                           xmlelement(
                                                                                                        "comp",
                                                                                           xmlattributes(
                                                                                                            'IVL_TS' as "xsi:type",
                                                                                           'A' as "operator"
                                                                                                        ),
                                                                                           xmlelement(
                                                                                                        "width",
                                                                                           xmlattributes(
                                                                                                                g_k_4_r_6a as "value"
                                                                                                                ,
                                                                                           g_k_4_r_6b as "unit"
                                                                                                            )
                                                                                                        )
                                                                                                    )
                                                                                                )
                                                                                   end,  

                                                              /* ---- End effectiveTime block ------ */   

                                                              /* Admin route */
                                                                                   case
                                                                                            when g_k_4_r_10_1_codelist is not null then
                                                                                                xmlelement(
                                                                                                    "routeCode",
                                                                                           xmlattributes(
                                                                                                        (
                                                                                                            select
                                                                                                                sender_local_code
                                                                                                            from
                                                                                                                vw_st_admin_route
                                                                                                            where
                                                                                                                    source_name_slc = 'EDQM'
                                                                                                                and mpd_st_admin_route_id = g_k_4_r_10_1_codelist
                                                                                                                and rownum = 1
                                                                                                        ) as "code",
                                                                                           '0.4.0.127.0.16.1.1.2.6' as "codeSystem"
                                                                                                    )
                                                                                                )
                                                                                            when g_k_4_r_10_1 is not null then
                                                                                                xmlelement(
                                                                                                    "routeCode",
                                                                                           decode(
                                                                                                        gom_e2b_r3_is_null_flavor(g_k_4_r_10_1
                                                                                                        ),
                                                                                                        null,
                                                                                                        null,
                                                                                                        1,
                                                                                                        xmlelement("originalText",
                                                                                                                   xmlattributes(g_k_4_r_10_1
                                                                                                                   as "nullFlavor")),
                                                                                                        xmlelement("originalText", g_k_4_r_10_1
                                                                                                        )
                                                                                                    )
                                                                                                )
                                                                                   end,  

                                                              /* End routeCode */

                                                                                   case
                                                                                       when g_k_4_r_1a is not null then
                                                                                                xmlelement(
                                                                                                    "doseQuantity",
                                                                                           xmlattributes(
                                                                                                        g_k_4_r_1a as "value",
                                                                                           g_k_4_r_1b as "unit"
                                                                                                    )
                                                                                                )
                                                                                   end,
                                                                                   xmlelement(
                                                                                        "consumable",
                                                                                   xmlattributes(
                                                                                            'CSM' as "typeCode"
                                                                                        ),
                                                                                   xmlelement(
                                                                                        "instanceOfKind",
                                                                                   xmlattributes(
                                                                                                'INST' as "classCode"
                                                                                            ),
                                                                                   xmlelement(
                                                                                                "productInstanceInstance",
                                                                                   xmlattributes(
                                                                                                    'MMAT' as "classCode",
                                                                                   'INSTANCE' as "determinerCode"
                                                                                                ),
                                                                                   decode(
                                                                                                    gom_e2b_r3_is_null_flavor(g_k_4_r_7
                                                                                                    ),
                                                                                                    null,
                                                                                                    xmlelement("lotNumberText",
                                                                                                               xmlattributes('UNK' as
                                                                                                               "nullFlavor")),
                                                                                                    1,
                                                                                                    xmlelement("lotNumberText",
                                                                                                               xmlattributes(g_k_4_r_7
                                                                                                               as "nullFlavor")),
                                                                                                    xmlelement("lotNumberText", g_k_4_r_7
                                                                                                    )
                                                                                                )
                                                                                            ),   
                                                                  /* End productInstanceInstance */
                                                                                   case
                                                                                       when g_k_4_r_9_1 is not null
                                                                                            or g_k_4_r_9_1_codelist is not null then
                                                                                                        xmlelement(
                                                                                                            "kindOfProduct",
                                                                                           xmlattributes(
                                                                                                                'MMAT' as "classCode"
                                                                                                                ,
                                                                                           'KIND' as "determinerCode"
                                                                                                            ),
                                                                                           xmlelement(
                                                                                                            "formCode",   
                                                                        /* IDMP */
                                                                                           xmlattributes(
                                                                                                                    (
                                                                                                                        select
                                                                                                                            sender_local_code
                                                                                                                        from
                                                                                                                            vw_st_pharm_form
                                                                                                                        where
                                                                                                                                source_name_slc = 'EDQM'
                                                                                                                            and mpd_st_pharm_form_id = g_k_4_r_9_1_codelist
                                                                                                                            and rownum = 1
                                                                                                                    ) as "code",
                                                                                           '0.4.0.127.0.16.1.1.2.1' as "codeSystem"
                                                                                                                ),
                                                                                           decode(
                                                                                                                    gom_e2b_r3_is_null_flavor
                                                                                                                    (g_k_4_r_9_1),
                                                                                                                    null,
                                                                                                                    null,
                                                                                                                    1,
                                                                                                                    xmlelement("originalText"
                                                                                                                    ,
                                                                                                                               xmlattributes
                                                                                                                               (g_k_4_r_9_1
                                                                                                                               as "nullFlavor"
                                                                                                                               )),
                                                                                                                    xmlelement("originalText"
                                                                                                                    , g_k_4_r_9_1)
                                                                                                                )
                                                                                                            )    
                                                                    /* End formCode */
                                                                                                        )
                                                                                   end  
                                                                  /* End kindOfProduct */
                                                                                        )   
                                                                /* End instanceOfKind */
                                                                                    ),   
                                                              /* End consumable */
                                                                                   case
                                                                                       when g_k_4_r_11_1_codelist is not null
                                                                                            or g_k_4_r_11_1 is not null then
                                                                                                xmlelement(
                                                                                                    "inboundRelationship",
                                                                                           xmlattributes(
                                                                                                        'REFR' as "typeCode"
                                                                                                    ),
                                                                                           xmlelement(
                                                                                                    "observation",
                                                                                           xmlattributes(
                                                                                                            'OBS' as "classCode",
                                                                                           'EVN' as "moodCode"
                                                                                                        ),
                                                                                           xmlelement(
                                                                                                            "code",
                                                                                           xmlattributes(
                                                                                                                '28' as "code",
                                                                                           '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem"
                                                                                           ,
                                                                                           '2.0' as "codeSystemVersion",
                                                                                           'parentRouteOfAdministration' as "displayName"
                                                                                                            )
                                                                                                        ),
                                                                                           case
                                                                                                                when g_k_4_r_11_1_codelist
                                                                                                                is not null then
                                                                                                                    xmlelement(
                                                                                                                        "value",
                                                                                                   xmlattributes(
                                                                                                                            'CE' as "xsi:type"
                                                                                                                            ,
                                                                                                   (
                                                                                                                                select
                                                                                                                                    sender_local_code
                                                                                                                                from
                                                                                                                                    vw_st_admin_route
                                                                                                                                where
                                                                                                                                        source_name_slc = 'EDQM'
                                                                                                                                    and
                                                                                                                                    mpd_st_admin_route_id = g_k_4_r_11_1_codelist
                                                                                                                                    and
                                                                                                                                    rownum = 1
                                                                                                                            ) as "code"
                                                                                                                            ,
                                                                                                   '0.4.0.127.0.16.1.1.2.6' as "codeSystem" /* EDQM */
                                                                                                                        )
                                                                                                                    )
                                                                                                                when g_k_4_r_11_1 is not
                                                                                                                null then
                                                                                                                    xmlelement(
                                                                                                                        "value",
                                                                                                   xmlattributes(
                                                                                                                            'CE' as "xsi:type"
                                                                                                                            ,
                                                                                                   '2.16.840.1.113883.3.989.2.1.1.14'
                                                                                                   as "codeSystem"
                                                                                                                        ),
                                                                                                   decode(
                                                                                                                            gom_e2b_r3_is_null_flavor
                                                                                                                            (g_k_4_r_11_1
                                                                                                                            ),
                                                                                                                            null,
                                                                                                                            null,
                                                                                                                            1,
                                                                                                                            xmlelement
                                                                                                                            ("originalText"
                                                                                                                            ,
                                                                                                                                       xmlattributes
                                                                                                                                       (
                                                                                                                                       g_k_4_r_11_1
                                                                                                                                       as
                                                                                                                                       "nullFlavor"
                                                                                                                                       )
                                                                                                                                       )
                                                                                                                                       ,
                                                                                                                            xmlelement
                                                                                                                            ("originalText"
                                                                                                                            , g_k_4_r_11_1
                                                                                                                            )
                                                                                                                        )
                                                                                                                    )
                                                                                           end  
                                                                  /* End value */
                                                                                                    )   
                                                                /* End observation */
                                                                                                )
                                                                                   end  
                                                              /* End inboundRelationship */
                                                                                )   
                                                            /* End substanceAdministration */
                                                                            )   
                                                          /* End outboundRelationship2 */)
                                                                        from
                                                                            gom_e2br3_g_k_4_r
                                                                        where
                                                                                gom_e2br3_g_k_4_r.master_id = gom_e2br3_g_k.master_id
                                                                            and gom_e2br3_g_k_4_r.revision = gom_e2br3_g_k.revision
                                                                            and gom_e2br3_g_k_4_r.product_id = gom_e2br3_g_k.id
                                                                    ),
                                                   /*FDA G.K.10A BLOCK*/
                                                                   case
                                                                       when fda_g_k_10a is not null then
                                                                                xmlelement(
                                                                                    "outboundRelationship2",
                                                                           xmlattributes(
                                                                                        'REFR' as "typeCode"
                                                                                    ),
                                                                           xmlelement(
                                                                                    "observation",
                                                                           xmlattributes(
                                                                                            'OBS' as "classCode",
                                                                           'EVN' as "moodCode"
                                                                                        ),
                                                                           xmlelement(
                                                                                            "code",
                                                                           xmlattributes(
                                                                                                '9' as "code",
                                                                           '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                                           '1.1' as "codeSystemVersion",
                                                                           'FDAAddDrugInformation' as "displayName"
                                                                                            )
                                                                                        ),
                                                                           case
                                                                               when to_char(fda_g_k_10a) = 'NI' then --field should be varchar2
                                                                                                    xmlelement(
                                                                                                        "value",
                                                                                   xmlattributes(
                                                                                                            'CE' as "xsi:type",
                                                                                   fda_g_k_10a as "nullFlavor",
                                                                                   '2.16.840.1.113883.3.989.2.1.1.7' as "codeSystem",
                                                                                   '1.0' as "codeSystemVersion"
                                                                                                        )
                                                                                                    )
                                                                               else
                                                                                   xmlelement(
                                                                                                        "value",
                                                                                   xmlattributes(
                                                                                                            'CE' as "xsi:type",
                                                                                   fda_g_k_10a as "code",
                                                                                   '2.16.840.1.113883.3.989.2.1.1.7' as "codeSystem",
                                                                                   '1.0' as "codeSystemVersion"
                                                                                                        )
                                                                                                    )
                                                                           end
                                                                                    )
                                                                                )
                                                                   end,
                                                  /* ----------------- CUMULATIVE DOSE  ---------------- */
                                                                   case
                                                                       when g_k_5a is not null
                                                                            and g_k_5b is not null then
                                                                                xmlelement(
                                                                                    "outboundRelationship2",
                                                                           xmlattributes(
                                                                                        'SUMM' as "typeCode"
                                                                                    ),
                                                                           xmlelement(
                                                                                    "observation",
                                                                           xmlattributes(
                                                                                            'OBS' as "classCode",
                                                                           'EVN' as "moodCode"
                                                                                        ),
                                                                           xmlelement(
                                                                                            "code",
                                                                           xmlattributes(
                                                                                                '14' as "code",
                                                                           '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                                           '2.0' as "codeSystemVersion",
                                                                           'cumulativeDoseToReaction' as "displayName"
                                                                                            )
                                                                                        ),
                                                                           xmlelement(
                                                                                            "value",
                                                                           xmlattributes(
                                                                                                'PQ' as "xsi:type",
                                                                           g_k_5a as "value",
                                                                           g_k_5b as "unit"
                                                                                            )
                                                                                        )
                                                                                    )   
                                                    /* End observation */
                                                                                )
                                                                   end,   
                                                  /* End outboundRelationship2 */
                                                                   case
                                                                       when g_k_6a is not null
                                                                            and g_k_6b is not null then
                                                                                xmlelement(
                                                                                    "outboundRelationship2",
                                                                           xmlattributes(
                                                                                        'PERT' as "typeCode"
                                                                                    ),
                                                                           xmlelement(
                                                                                    "observation",
                                                                           xmlattributes(
                                                                                            'OBS' as "classCode",
                                                                           'EVN' as "moodCode"
                                                                                        ),
                                                                           xmlelement(
                                                                                            "code",
                                                                           xmlattributes(
                                                                                                '16' as "code",
                                                                           '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                                           '2.0' as "codeSystemVersion",
                                                                           'gestationPeriod' as "displayName"
                                                                                            )
                                                                                        ),
                                                                           xmlelement(
                                                                                            "value",
                                                                           xmlattributes(
                                                                                                'PQ' as "xsi:type",
                                                                           g_k_6a as "value",
                                                                           g_k_6b as "unit"
                                                                                            )
                                                                                        )
                                                                                    )   
                                                    /* End observation */
                                                                                )
                                                                   end,   
                                                  /* End outboundRelationship2 */
                                                                   (
                                                                        select
                                                                            xmlagg(xmlelement(
                                                                                "outboundRelationship2",
                                                                                   xmlattributes(
                                                                                    'PERT' as "typeCode"
                                                                                ),
                                                                                   xmlelement(
                                                                                "observation",
                                                                                   xmlattributes(
                                                                                        'OBS' as "classCode",
                                                                                   'EVN' as "moodCode"
                                                                                    ),
                                                                                   xmlelement(
                                                                                        "code",
                                                                                   xmlattributes(
                                                                                            '31' as "code",
                                                                                   '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem"
                                                                                   ,
                                                                                   '2.0' as "codeSystemVersion",
                                                                                   'recurranceOfReaction' as "displayName"
                                                                                        )
                                                                                    ),
                                                                                   xmlelement(
                                                                                        "value",
                                                                                   xmlattributes(
                                                                                            'CE' as "xsi:type",
                                                                                   g_k_9_i_4 as "code",
                                                                                   '2.16.840.1.113883.3.989.2.1.1.16' as "codeSystem"
                                                                                   ,
                                                                                   '2.0' as "codeSystemVersion"
                                                                                        )
                                                                                    ),
                                                                                   xmlelement(
                                                                                        "outboundRelationship1",
                                                                                   xmlattributes(
                                                                                            'REFR' as "typeCode"
                                                                                        ),
                                                                                   xmlelement(
                                                                                        "actReference",
                                                                                   xmlattributes(
                                                                                                'OBS' as "classCode",
                                                                                   'EVN' as "moodCode"
                                                                                            ),
                                                                                   xmlelement(
                                                                                        "id",
                                                                                   xmlattributes(
                                                                                                    uuid as "root"
                                                                                                )
                                                                                            )
                                                                                        )   
                                                              /* End actReference */
                                                                                    )   
                                                            /* End outboundRelationship1 */
                                                                                )   
                                                          /* End observation */
                                                                            )   
                                                        /* End outboundRelationship2 */)
                                                                        from
                                                                            (
                                                                                select distinct
                                                                                    g_k_9_i_4,
                                                                                    events.uuid uuid
                                                                                from
                                                                                         gom_e2br3_g_k_9_i
                                                                                    join gom_e2br3_e events on events.master_id = gom_e2br3_g_k_9_i.master_id
                                                                                                               and events.revision = gom_e2br3_g_k_9_i.revision
                                                                                                               and events.id = gom_e2br3_g_k_9_i.event_id
                                                                                where
                                                                                        gom_e2br3_g_k_9_i.master_id = gom_e2br3_g_k.master_id
                                                                                    and gom_e2br3_g_k_9_i.revision = gom_e2br3_g_k.revision
                                                                                    and gom_e2br3_g_k_9_i.product_id = gom_e2br3_g_k.id
                                                                                    and g_k_9_i_4 is not null
                                                                            )
                                                                    ),   
                                                     /* Drug codes */
                                                                   (
                                                                        select
                                                                            xmlagg(xmlelement(
                                                                                "outboundRelationship2",
                                                                                   xmlattributes(
                                                                                    'REFR' as "typeCode"
                                                                                ),
                                                                                   xmlelement(
                                                                                "observation",
                                                                                   xmlattributes(
                                                                                        'OBS' as "classCode",
                                                                                   'EVN' as "moodCode"
                                                                                    ),
                                                                                   xmlelement(
                                                                                        "code",
                                                                                   xmlattributes(
                                                                                            '9' as "code",
                                                                                   '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem"
                                                                                   ,
                                                                                   '2.0' as "codeSystemVersion",
                                                                                   'codedDrugInformation' as "displayName"
                                                                                        )
                                                                                    ),
                                                                                   xmlelement(
                                                                                        "value",
                                                                                   xmlattributes(
                                                                                            'CE' as "xsi:type",
                                                                                   g_k_10_r as "code",
                                                                                   '2.16.840.1.113883.3.989.2.1.1.17' as "codeSystem"
                                                                                   ,
                                                                                   '2.0' as "codeSystemVersion"
                                                                                        )
                                                                                    )
                                                                                )   /* End observation */
                                                                            ) /* End outboundRelationship2 */)  /* End XML agg */
                                                                        from
                                                                            gom_e2br3_g_k_10_r
                                                                        where
                                                                                gom_e2br3_g_k_10_r.master_id = gom_e2br3_g_k.master_id
                                                                            and gom_e2br3_g_k_10_r.revision = gom_e2br3_g_k.revision
                                                                            and gom_e2br3_g_k_10_r.product_id = gom_e2br3_g_k.id
                                                                    ),
                                                                   xmlelement(
                                                                        "outboundRelationship2",
                                                                   xmlattributes(
                                                                            'REFR' as "typeCode"
                                                                        ),
                                                                   xmlelement(
                                                                        "observation",
                                                                   xmlattributes(
                                                                                'OBS' as "classCode",
                                                                   'EVN' as "moodCode"
                                                                            ),
                                                                   xmlelement(
                                                                                "code",
                                                                   xmlattributes(
                                                                                    '2' as "code",
                                                                   '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                                   '2.0' as "codeSystemVersion",
                                                                   'additionalInformation' as "displayName"
                                                                                )
                                                                            ),
                                                                   xmlelement(
                                                                                "value",
                                                                   xmlattributes(
                                                                                    'ST' as "xsi:type"
                                                                                ),
                                                                                g_k_11
                                                                            )
                                                                        )   
                                                    /* End observation */
                                                                    ),   
                                                  /* End outboundRelationship2 */
                                                                   (
                                                                        select
                                                                            xmlagg(   
                                                        /* ------------------ INDICATIONS ---------------------------*/xmlelement(
                                                                                "inboundRelationship",
                                                                                   xmlattributes(
                                                                                    'RSON' as "typeCode"
                                                                                ),
                                                                                   xmlelement(
                                                                                "observation",
                                                                                   xmlattributes(
                                                                                        'OBS' as "classCode",
                                                                                   'EVN' as "moodCode"
                                                                                    ),
                                                                                   xmlelement(
                                                                                        "code",
                                                                                   xmlattributes(
                                                                                            '19' as "code",
                                                                                   '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem"
                                                                                   ,
                                                                                   '2.0' as "codeSystemVersion",
                                                                                   'indication' as "displayName"
                                                                                        )
                                                                                    ),
                                                                                   xmlelement(
                                                                                        "value",
                                                                                   xmlattributes(
                                                                                            'CE' as "xsi:type",
                                                                                   g_k_7_r_2b as "code",
                                                                                   '2.16.840.1.113883.6.163' as "codeSystem",
                                                                                   rpad(g_k_7_r_2a, 4, '.0') as "codeSystemVersion"
                                                                                        ),
                                                                                   decode(
                                                                                            gom_e2b_r3_is_null_flavor(g_k_7_r_1),
                                                                                            null,
                                                                                            null,
                                                                                            1,
                                                                                            xmlelement("originalText",
                                                                                                       xmlattributes(g_k_7_r_1 as "nullFlavor"
                                                                                                       )),
                                                                                            xmlelement("originalText", g_k_7_r_1)
                                                                                        )
                                                                                    ),   
                                                            /* End value */
                                                                                   xmlelement(
                                                                                        "performer",
                                                                                   xmlattributes(
                                                                                            'PRF' as "typeCode"
                                                                                        ),
                                                                                   xmlelement(
                                                                                        "assignedEntity",
                                                                                   xmlattributes(
                                                                                                'ASSIGNED' as "classCode"
                                                                                            ),
                                                                                   xmlelement(
                                                                                        "code",
                                                                                   xmlattributes(
                                                                                                    '3' as "code",
                                                                                   '2.16.840.1.113883.3.989.2.1.1.21' as "codeSystem"
                                                                                   ,
                                                                                   '2.0' as "codeSystemVersion",
                                                                                   'sourceReporter' as " displayName"
                                                                                                )
                                                                                            )
                                                                                        )   
                                                              /* End assignedEntity */
                                                                                    )   
                                                            /* End performer */
                                                                                )   
                                                          /* End observation */
                                                                            )   
                                                        /* End inboundRelationship */)
                                                                        from
                                                                            gom_e2br3_g_k_7_r
                                                                        where
                                                                                gom_e2br3_g_k_7_r.master_id = gom_e2br3_g_k.master_id
                                                                            and gom_e2br3_g_k_7_r.revision = gom_e2br3_g_k.revision
                                                                            and gom_e2br3_g_k_7_r.product_id = gom_e2br3_g_k.id
                                                                    ),
                                                                   case
                                                                       when g_k_8 is not null then
                                                                                xmlelement(
                                                                                    "inboundRelationship",
                                                                           xmlattributes(
                                                                                        'CAUS' as "typeCode"
                                                                                    ),
                                                                           xmlelement(
                                                                                    "act",
                                                                           xmlattributes(
                                                                                            'ACT' as "classCode",
                                                                           'EVN' as "moodCode"
                                                                                        ),
                                                                           xmlelement(
                                                                                    "code",
                                                                           xmlattributes(
                                                                                                g_k_8 as "code",
                                                                           '2.16.840.1.113883.3.989.2.1.1.15' as "codeSystem",
                                                                           '2.0' as "codeSystemVersion"
                                                                                            )
                                                                                        )
                                                                                    )   
                                                    /* End act */
                                                                                )
                                                                   end  
                                                  /* inboundRelationship */
                                                                )   
                                                  /* End substanceAdministration */
                                                            )   
                                                /* End component */)
                                                        from
                                                            gom_e2br3_g_k
                                                            left join gom_e2br3_g_k_device on gom_e2br3_g_k.id = gom_e2br3_g_k_device.gom_e2br3_g_k_id
                                                            left join gom_e2bfda_b_4_k_20 on gom_e2br3_g_k.id = gom_e2bfda_b_4_k_20.product_id
                                                        where
                                                                gom_e2br3_g_k.master_id = gom_e2br3_c.master_id
                                                            and gom_e2br3_g_k.revision = gom_e2br3_c.revision
                                                            and gom_e2br3_g_k.g_k_1 is not null  
                                              -- Blinding logic  
                                                            and(l_caseblindingstatus = 'UNBLINDED'
                                                                and p_blinding = 1
                                                                and g_k_2_5 != 'false'
                                                                or l_caseblindingstatus = 'UNBLINDED'
                                                                and p_blinding = 0
                                                                and g_k_2_5 != 'true'
                                                                or l_caseblindingstatus in('BLINDED', 'N/A'))
                                                    )   
                                          /* End product XMLAGG */
                                                )   
                                        /* End Product SELECT */   
                                        /* End organizer */
                                            )   
                                      /* End subjectOf2 */
                                        )   
                                    /* End primaryrole */
                                    ),   
                                  /* End subject1*/
                                    (
                                        select
                                            xmlagg(xmlelement(
                                                "component",
                                                   xmlattributes(
                                                    'COMP' as "typeCode"
                                                ),
                                                   xmlelement(
                                                "causalityAssessment",
                                                   xmlattributes(
                                                        'OBS' as "classCode",
                                                   'EVN' as "moodCode"
                                                    ),
                                                   xmlelement(
                                                        "code",
                                                   xmlattributes(
                                                            '20' as "code",
                                                   '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                   '2.0' as "codeSystemVersion",
                                                   'interventionCharacterization' as "displayName"
                                                        )
                                                    ),
                                                   xmlelement(
                                                        "value",
                                                   xmlattributes(
                                                            'CE' as "xsi:type",
                                                   g_k_1 as "code",
                                                   '2.16.840.1.113883.3.989.2.1.1.13' as "codeSystem",
                                                   '2.0' as "codeSystemVersion"
                                                        )
                                                    ),
                                                   xmlelement(
                                                        "subject2",
                                                   xmlattributes(
                                                            'SUBJ' as "typeCode"
                                                        ),
                                                   xmlelement(
                                                        "productUseReference",
                                                   xmlattributes(
                                                                'SBADM' as "classCode",
                                                   'EVN' as "moodCode"
                                                            ),
                                                   xmlelement(
                                                        "id",
                                                   xmlattributes(
                                                                    gom_e2br3_g_k.uuid as "root"
                                                                )
                                                            )   
                                                /* PRODUCT ID */
                                                        )   
                                              /* End productUseReference */
                                                    )   
                                            /* End subject2 */
                                                )   
                                          /* End causalityAssessment */
                                            )
                                        /* End component */)
                                        from
                                            gom_e2br3_g_k
                                        where
                                                gom_e2br3_g_k.master_id = gom_e2br3_c.master_id
                                            and gom_e2br3_g_k.revision = gom_e2br3_c.revision
                                            and gom_e2br3_g_k.g_k_1 is not null /* Only show products with a valid E2B R3 drug type */ 
                                      -- Blinding logic  
                                            and(l_caseblindingstatus = 'UNBLINDED'
                                                and p_blinding = 1
                                                and g_k_2_5 != 'false'
                                                or l_caseblindingstatus = 'UNBLINDED'
                                                and p_blinding = 0
                                                and g_k_2_5 != 'true'
                                                or l_caseblindingstatus in('BLINDED', 'N/A'))
                                    ),
                                  
                                 /*FDA G.k.1a blcok*/
                                    (
                                        select
                                            xmlagg(xmlelement(
                                                "component",
                                                   xmlattributes(
                                                    'COMP' as "typeCode"
                                                ),
                                                   xmlelement(
                                                "causalityAssessment",
                                                   xmlattributes(
                                                        'OBS' as "classCode",
                                                   'EVN' as "moodCode"
                                                    ),
                                                   xmlelement(
                                                        "code",
                                                   xmlattributes(
                                                            '20' as "code",
                                                   '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                   'interventionCharacterization' as "displayName"
                                                        )
                                                    ),
                                                   xmlelement(
                                                        "value",
                                                   xmlattributes(
                                                            'CE' as "xsi:type",
                                                   fda_g_k_1_a as "code",
                                                   '2.16.840.1.113883.3.989.5.1.2.1.1.8' as "codeSystem",
                                                   'Similar Device' as "displayName"
                                                        )
                                                    ),
                                                   xmlelement(
                                                        "subject2",
                                                   xmlattributes(
                                                            'SUBJ' as "typeCode"
                                                        ),
                                                   xmlelement(
                                                        "productUseReference",
                                                   xmlattributes(
                                                                'SBADM' as "classCode",
                                                   'EVN' as "moodCode"
                                                            ),
                                                   xmlelement(
                                                        "id",
                                                   xmlattributes(
                                                                    gom_e2br3_g_k.uuid as "root"
                                                                )
                                                            )   
                                                      /* PRODUCT ID */
                                                        )   
                                                   /* End productUseReference */
                                                    )
                                                )
                                            )
                                        /* End component */)
                                        from
                                            gom_e2br3_g_k
                                        where
                                                gom_e2br3_g_k.master_id = gom_e2br3_c.master_id
                                            and gom_e2br3_g_k.revision = gom_e2br3_c.revision
                                            and gom_e2br3_g_k.g_k_1 is not null /* Only show products with a valid E2B R3 drug type */
                                            and gom_e2br3_g_k.fda_g_k_1_a is not null
                                      -- Blinding logic  
                                            and(l_caseblindingstatus = 'UNBLINDED'
                                                and p_blinding = 1
                                                and g_k_2_5 != 'false'
                                                or l_caseblindingstatus = 'UNBLINDED'
                                                and p_blinding = 0
                                                and g_k_2_5 != 'true'
                                                or l_caseblindingstatus in('BLINDED', 'N/A'))
                                    ),
                                  /* ------------------------------------ FREE TEXT EVENT ASSESSMENT - (Non-EU) --------------------------------------------- */
                                    (
                                        select
                                            xmlagg(xmlelement(
                                                "component",
                                                   xmlattributes(
                                                    'COMP' as "typeCode"
                                                ),
                                                   xmlelement(
                                                "causalityAssessment",
                                                   xmlattributes(
                                                        'OBS' as "classCode",
                                                   'EVN' as "moodCode"
                                                    ),
                                                   xmlelement(
                                                        "code",
                                                   xmlattributes(
                                                            '39' as "code",
                                                   '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                   '2.0' as "codeSystemVersion",
                                                   'causality' as "displayName"
                                                        )
                                                    ),
                                                   xmlelement(
                                                        "value",   
                                                -- Assessment - freetext
                                                   xmlattributes(
                                                            'ST' as "xsi:type"
                                                        ),
                                                        gom_e2br3_g_k_9_i.g_k_9_i_2_r_3
                                                    ),
                                                   xmlelement(
                                                        "methodCode",   
                                              -- Method    
                                                   xmlelement(
                                                            "originalText",
                                                            gom_e2br3_g_k_9_i.g_k_9_i_2_r_2
                                                        )
                                                    ),
                                                   xmlelement(
                                                        "author",
                                                   xmlattributes(
                                                            'AUT' as "typeCode"
                                                        ),
                                                   xmlelement(
                                                        "assignedEntity",
                                                   xmlattributes(
                                                                'ASSIGNED' as "classCode"
                                                            ),
                                                   xmlelement(
                                                        "code",
                                                   xmlelement(
                                                                    "originalText",
                                                                    gom_e2br3_g_k_9_i.g_k_9_i_2_r_1
                                                                )
                                                            )
                                                        )   
                                              /* End assignedEntity  */
                                                    ),   
                                            /* End author  */
                                                   xmlelement(
                                                        "subject1",
                                                   xmlattributes(
                                                            'SUBJ' as "typeCode"
                                                        ),
                                                   xmlelement(
                                                        "adverseEffectReference",
                                                   xmlattributes(
                                                                'OBS' as "classCode",
                                                   'EVN' as "moodCode"
                                                            ),
                                                   xmlelement(
                                                        "id",
                                                   xmlattributes(
                                                                    events.uuid as "root"
                                                                )
                                                            )
                                                        )   
                                              /* End adverseEffectReference  */
                                                    ),   
                                            /* End subject1	*/
                                                   xmlelement(
                                                        "subject2",
                                                   xmlattributes(
                                                            'SUBJ' as "typeCode"
                                                        ),
                                                   xmlelement(
                                                        "productUseReference",
                                                   xmlattributes(
                                                                'SBADM' as "classCode",
                                                   'EVN' as "moodCode"
                                                            ),
                                                   xmlelement(
                                                        "id",
                                                   xmlattributes(
                                                                    gom_e2br3_g_k.uuid as "root"
                                                                )
                                                            )
                                                        )   
                                              /* productUseReference  */
                                                    )   
                                            /* subject2  */
                                                )   
                                          /* causalityAssessment  */
                                            )   
                                        /* component  */)
                                        from
                                            gom_e2br3_g_k_9_i
                                            left join gom_lv      g_k_9_i_2_r_1_eu on g_k_9_i_2_r_1_eu.lv_refid = 523
                                                                                 and(g_k_9_i_2_r_1_eu.lv_charval2 = gom_e2br3_g_k_9_i.g_k_9_i_2_r_1
                                                                                 )
                                            left join gom_lv      g_k_9_i_2_r_3_eu on g_k_9_i_2_r_3_eu.lv_refid = 524
                                                                                 and(g_k_9_i_2_r_3_eu.lv_charval2 = gom_e2br3_g_k_9_i.g_k_9_i_2_r_3
                                                                                 )
                                            join gom_e2br3_e events on events.master_id = gom_e2br3_g_k_9_i.master_id
                                                                       and events.revision = gom_e2br3_g_k_9_i.revision
                                                                       and events.id = gom_e2br3_g_k_9_i.event_id
                                            join gom_e2br3_g_k on gom_e2br3_g_k_9_i.master_id = gom_e2br3_g_k.master_id
                                                                  and gom_e2br3_g_k_9_i.revision = gom_e2br3_g_k.revision
                                                                  and gom_e2br3_g_k_9_i.product_id = gom_e2br3_g_k.id
                                                                  and gom_e2br3_g_k.g_k_1 in(1, 3) -- suspect and Interacting only  
                                        where
                                                gom_e2br3_g_k_9_i.master_id = gom_e2br3_c.master_id
                                            and gom_e2br3_g_k_9_i.revision = gom_e2br3_c.revision
                                            and gom_e2br3_g_k_9_i.g_k_9_i_2_r_2 != '1' -- NOT EU method of assessment

                                      -- Blinding logic  
                                            and(l_caseblindingstatus = 'UNBLINDED'
                                                and p_blinding = 1
                                                and g_k_2_5 != 'false'
                                                or l_caseblindingstatus = 'UNBLINDED'
                                                and p_blinding = 0
                                                and g_k_2_5 != 'true'
                                                or l_caseblindingstatus in('BLINDED', 'N/A'))
                                    ),   

                                  /* -------------------------- COMMENTS ----------------------- */
                                    xmlelement(
                                        "component1",
                                        xmlattributes(
                                            'COMP' as "typeCode"
                                        ),
                                        xmlelement(
                                        "observationEvent",
                                            xmlattributes(
                                                'OBS' as "classCode",
                                                'EVN' as "moodCode"
                                            ),
                                            xmlelement(
                                                "code",
                                                xmlattributes(
                                                    '10' as "code",
                                                    '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                    '2.0' as "codeSystemVersion",
                                                    'comment' as "displayName"
                                                )
                                            ),
                                            xmlelement(
                                                "value",
                                                xmlattributes(
                                                    'ED' as "xsi:type"
                                                ),
                                                h_2
                                            ),
                                            xmlelement(
                                                "author",
                                                xmlattributes(
                                                    'AUT' as "typeCode"
                                                ),
                                                xmlelement(
                                                "assignedEntity",
                                                    xmlattributes(
                                                        'ASSIGNED' as "classCode"
                                                    ),
                                                    xmlelement(
                                                "code",
                                                        xmlattributes(
                                                            '3' as "code",
                                                            '2.16.840.1.113883.3.989.2.1.1.21' as "codeSystem",
                                                            '2.0' as "codeSystemVersion",
                                                            'sourceReporter' as "displayName"
                                                        )
                                                    )
                                                )   
                                        /* End assignedEntity */
                                            )   
                                      /* author */
                                        )   
                                    /* observationEvent */
                                    ),   
                                  /* component1 */
                                    (
                                        select
                                            xmlagg(xmlelement(
                                                "component1",
                                                   xmlattributes(
                                                    'COMP' as "typeCode"
                                                ),
                                                   xmlelement(
                                                "observationEvent",
                                                   xmlattributes(
                                                        'OBS' as "classCode",
                                                   'EVN' as "moodCode"
                                                    ),
                                                   xmlelement(
                                                        "code",
                                                   xmlattributes(
                                                            '15' as "code",
                                                   '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                   '2.0' as "codeSystemVersion",
                                                   'diagnosis' as "displayName"
                                                        )
                                                    ),
                                                   xmlelement(
                                                        "value",
                                                   xmlattributes(
                                                            'CE' as "xsi:type",
                                                   h_3_r_1b as "code",
                                                   '2.16.840.1.113883.6.163' as "codeSystem",
                                                   rpad(h_3_r_1a, 4, '.0') as "codeSystemVersion"
                                                        )
                                                    ),
                                                   xmlelement(
                                                        "author",
                                                   xmlattributes(
                                                            'AUT' as "typeCode"
                                                        ),
                                                   xmlelement(
                                                        "assignedEntity",
                                                   xmlattributes(
                                                                'ASSIGNED' as "classCode"
                                                            ),
                                                   xmlelement(
                                                        "code",
                                                   xmlattributes(
                                                                    '1' as "code",
                                                   '2.16.840.1.113883.3.989.2.1.1.21' as "codeSystem",
                                                   '2.0' as "codeSystemVersion",
                                                   'sender' as "displayName"
                                                                )
                                                            )
                                                        )   
                                              /* End assignedEntity */
                                                    )   
                                            /* End author */
                                                )   
                                          /* End observationEvent */
                                            )   
                                        /* End component1 */)
                                        from
                                            gom_e2br3_h_3_r
                                        where
                                                gom_e2br3_h_3_r.master_id = gom_e2br3_c.master_id
                                            and gom_e2br3_h_3_r.revision = gom_e2br3_c.revision
                                    ),
                                    xmlelement(
                                        "component1",
                                        xmlattributes(
                                            'COMP' as "typeCode"
                                        ),
                                        xmlelement(
                                        "observationEvent",
                                            xmlattributes(
                                                'OBS' as "classCode",
                                                'EVN' as "moodCode"
                                            ),
                                            xmlelement(
                                                "code",
                                                xmlattributes(
                                                    '10' as "code",
                                                    '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                                    '2.0' as "codeSystemVersion",
                                                    'comment' as "displayName"
                                                )
                                            ),
                                            xmlelement(
                                                "value",
                                                xmlattributes(
                                                    'ED' as "xsi:type"
                                                ),
                                                h_4
                                            ),
                                            xmlelement(
                                                "author",
                                                xmlattributes(
                                                    'AUT' as "typeCode"
                                                ),
                                                xmlelement(
                                                "assignedEntity",
                                                    xmlattributes(
                                                        'ASSIGNED' as "classCode"
                                                    ),
                                                    xmlelement(
                                                "code",
                                                        xmlattributes(
                                                            '1' as "code",
                                                            '2.16.840.1.113883.3.989.2.1.1.21' as "codeSystem",
                                                            '2.0' as "codeSystemVersion",
                                                            'sender' as "displayName"
                                                        )
                                                    )
                                                )   
                                        /* End assignedEntity */
                                            )   
                                      /* End author */
                                        )   
                                    /* End observationEvent */
                                    )   
                                  /* End component1 */
                                )   
                                /* End adverseEventAssessment */
                            ),   
                              /* End Component */
                            xmlelement(
                                "component",
                                xmlattributes(
                                    'COMP' as "typeCode"
                                ),
                                xmlelement(
                                "observationEvent",
                                    xmlattributes(
                                        'EVN' as "moodCode",
                                        'OBS' as "classCode"
                                    ),
                                    xmlelement(
                                        "code",
                                        xmlattributes(
                                            '1' as "code",
                                            '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                            '2.0' as "codeSystemVersion",
                                            'additionalDocumentsAvailable' as "displayName"
                                        )
                                    ),
                                    gom_e2b_r3_get_bl_element(
                                        p_type  => 'BL',
                                        p_value => c_1_6_1
                                    ) -- This element is mandatory and therefore we use UNK nullflavor when not available    
                                )   
                                /* End observationEvent */
                            ),   
                              /* component */
                            xmlelement(
                                "component",
                                xmlattributes(
                                    'COMP' as "typeCode"
                                ),
                                xmlelement(
                                "observationEvent",
                                    xmlattributes(
                                        'OBS' as "classCode",
                                        'EVN' as "moodCode"
                                    ),
                                    xmlelement(
                                        "code",
                                        xmlattributes(
                                            'C156384' as "code",
                                            '2.16.840.1.113883.3.26.1.1' as "codeSystem",
                                            'Combination Product Report Indicator' as "displayName"
                                        )
                                    ),
                                    gom_e2b_r3_get_bl_element(
                                        p_type  => 'BL',
                                        p_value => l_combo
                                    )
                                )   
                                /* observationEvent */
                            ),   
                              /* component */
                            xmlelement(
                                "component",
                                xmlattributes(
                                    'COMP' as "typeCode"
                                ),
                                xmlelement(
                                "observationEvent",
                                    xmlattributes(
                                        'OBS' as "classCode",
                                        'EVN' as "moodCode"
                                    ),
                                    xmlelement(
                                        "code",
                                        xmlattributes(
                                            '23' as "code",
                                            '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                            '2.0' as "codeSystemVersion",
                                            'localCriteriaForExpedited' as "displayName"
                                        )
                                    ),
                                    gom_e2b_r3_get_bl_element(
                                        p_type  => 'BL',
                                        p_value => p_expedited
                                    )
                                )   
                                /* observationEvent */
                            ),   
                                                     /* component */

                            xmlelement(
                                "component",
                                xmlattributes(
                                    'COMP' as "typeCode"
                                ),
                                xmlelement(
                                "observationEvent",
                                    xmlattributes(
                                        'OBS' as "classCode",
                                        'EVN' as "moodCode"
                                    ),
                                    xmlelement(
                                        "code",
                                        xmlattributes(
                                            'C54588' as "code",
                                            '2.16.840.1.113883.3.26.1.1' as "codeSystem",
                                            'localCriteriaReportType' as "displayName"
                                        )
                                    ),
                                    xmlelement(
                                        "value",
                                        xmlattributes(
                                            'CE' as "xsi:type",
                                            p_timeline as "code",
                                            '2.16.840.1.113883.3.989.5.1.2.2.1.1.1' as "codeSystem"
                                        )
                                    )
                                )   
                                /* observationEvent */
                            ), 
                              /* component */
                            (
                                select
                                    xmlagg(xmlelement(
                                        "component",
                                           xmlattributes(
                                            'COMP' as "typeCode"
                                        ),
                                           xmlelement(
                                        "observationEvent",
                                           xmlattributes(
                                                'OBS' as "classCode",
                                           'EVN' as "moodCode"
                                            ),
                                           xmlelement(
                                                "code",
                                           xmlattributes(
                                                    '36' as "code",
                                           '2.16.840.1.113883.3.989.2.1.1.19' as "codeSystem",
                                           '2.0' as "codeSystemVersion",
                                           'summaryAndComment' as "displayName"
                                                )
                                            ),
                                           xmlelement(
                                                "value",
                                           xmlattributes(
                                                    'ED' as "xsi:type",
                                           (
                                                        select
                                                            lower(lv_charval3)
                                                        from
                                                            gom_lv
                                                        where
                                                                lv_refid = 521
                                                            and lv_charval1 = h_5_r_1b
                                                    ) as "language"
                                                ),
                                                h_5_r_1a
                                            ),
                                           xmlelement(
                                                "author",
                                           xmlattributes(
                                                    'AUT' as "typeCode"
                                                ),
                                           xmlelement(
                                                "assignedEntity",
                                           xmlattributes(
                                                        'ASSIGNED' as "classCode"
                                                    ),
                                           xmlelement(
                                                "code",
                                           xmlattributes(
                                                            '2' as "code",
                                           '2.16.840.1.113883.3.989.2.1.1.21' as "codeSystem",
                                           '1.0' as "codeSystemVersion",
                                           'reporter' as "displayName"
                                                        )
                                                    )
                                                )   
                                          /* End assignedEntity */
                                            )   
                                        /* End author	 */
                                        )   
                                      /* End observationEvent */
                                    )   
                                    /* End component */)
                                from
                                    gom_e2br3_h_5_r
                                where
                                        gom_e2br3_h_5_r.master_id = gom_e2br3_c.master_id
                                    and gom_e2br3_h_5_r.revision = gom_e2br3_c.revision
                                    and gom_e2br3_h_5_r.h_5_r_1a is not null

                                    /* HLP-7478 - switchable section via codelist*/
                                    and not exists(
                                        select
                                            1
                                        from
                                            gom_lv
                                        where
                                                lv_refid = 1003
                                            and lv_charval1 = 'P630_H_5_R_1A'
                                            and lv_numval4 = 1 /* Hide*/
                                    )
                            ),
                            xmlelement(
                                "outboundRelationship",
                                xmlattributes(
                                    'SPRT' as "typeCode"
                                ),
                                xmlelement(
                                "relatedInvestigation",
                                    xmlattributes(
                                        'INVSTG' as "classCode",
                                        'EVN' as "moodCode"
                                    ),
                                    xmlelement(
                                        "code",
                                        xmlattributes(
                                            '1' as "code",
                                            '2.16.840.1.113883.3.989.2.1.1.22' as "codeSystem",
                                            '2.0' as "codeSystemVersion",
                                            'initialReport' as "displayName"
                                        )
                                    ),
                                    xmlelement(
                                        "subjectOf2",
                                        xmlattributes(
                                            'SUBJ' as "typeCode"
                                        ),
                                        xmlelement(
                                        "controlActEvent",
                                            xmlattributes(
                                                'CACT' as "classCode",
                                                'EVN' as "moodCode"
                                            ),
                                            xmlelement(
                                        "author",
                                                xmlattributes(
                                                    'AUT' as "typeCode"
                                                ),
                                                xmlelement(
                                        "assignedEntity",
                                                    xmlattributes(
                                                        'ASSIGNED' as "classCode"
                                                    ),
                                                    xmlelement(
                                        "code",
                                                        xmlattributes(
                                                            c_1_8_2 as "code",
                                                            '2.16.840.1.113883.3.989.2.1.1.3' as "codeSystem",
                                                            '2.0' as "codeSystemVersion"
                                                        )
                                                    )
                                                )   
                                        /* assignedEntity */
                                            )   
                                      /* author */
                                        )   
                                    /* controlActEvent */
                                    )   
                                  /* subjectOf2 */
                                )   
                                /* relatedInvestigation */
                            ),   
                              /* outboundRelationship */
                            (
                                select
                                    xmlagg(xmlelement(
                                        "outboundRelationship",
                                           xmlattributes(
                                            'SPRT' as "typeCode"
                                        ),
                                           xmlelement(
                                        "relatedInvestigation",
                                           xmlattributes(
                                                'INVSTG' as "classCode",
                                           'EVN' as "moodCode"
                                            ),
                                           xmlelement(
                                                "code",
                                           xmlattributes(
                                                    'NA' as "nullFlavor"
                                                )
                                            ),
                                           xmlelement(
                                                "subjectOf2",
                                           xmlattributes(
                                                    'SUBJ' as "typeCode"
                                                ),
                                           xmlelement(
                                                "controlActEvent",
                                           xmlattributes(
                                                        'CACT' as "classCode",
                                           'EVN' as "moodCode"
                                                    ),
                                           xmlelement(
                                                "id",
                                           xmlattributes(
                                                            c_1_10_r as "extension",
                                           '2.16.840.1.113883.3.989.2.1.3.2' as "root"
                                                        )
                                                    )
                                                )   
                                          /* End controlActEvent */
                                            )   
                                        /* End subjectOf2 */
                                        )   
                                      /* End relatedInvestigation */
                                    )   
                                    /* End outboundRelationship */)
                                from
                                    gom_e2br3_c_1_10_r
                                where
                                        gom_e2br3_c_1_10_r.master_id = gom_e2br3_c.master_id
                                    and gom_e2br3_c_1_10_r.revision = gom_e2br3_c.revision
                            ),   
                              /* ---------------------- PRIMARY SOURCES ------------------------- */
                            (
                                select
                                    xmlagg(xmlelement(
                                        "outboundRelationship",
                                           xmlattributes('SPRT' as "typeCode"),
                                           case
                                               when c_2_r_5 = 1 then
                                                    xmlelement(
                                                        "priorityNumber",
                                                   xmlattributes(
                                                            c_2_r_5 as "value"
                                                        )
                                                    )
                                           end,
                                           xmlelement(
                                            "relatedInvestigation",
                                           xmlattributes(
                                                'INVSTG' as "classCode",
                                           'EVN' as "moodCode"
                                            ),
                                           xmlelement(
                                                "code",
                                           xmlattributes(
                                                    '2' as "code",
                                           '2.16.840.1.113883.3.989.2.1.1.22' as "codeSystem",
                                           '2.0' as "codeSystemVersion",
                                           'sourceReport' as "displayName"
                                                )
                                            ),
                                           xmlelement(
                                                "subjectOf2",
                                           xmlattributes(
                                                    'SUBJ' as "typeCode"
                                                ),
                                           xmlelement(
                                                "controlActEvent",
                                           xmlattributes(
                                                        'CACT' as "classCode",
                                           'EVN' as "moodCode"
                                                    ),
                                           xmlelement(
                                                "author",
                                           xmlattributes(
                                                            'AUT' as "typeCode"
                                                        ),
                                           xmlelement(
                                                "assignedEntity",
                                           xmlattributes('ASSIGNED' as "classCode"),
                                           case
                                               when c_2_r_2_3 is not null
                                                    or c_2_r_2_4 is not null
                                                    or c_2_r_2_5 is not null
                                                    or c_2_r_2_6 is not null then
                                                                        xmlelement(
                                                                            "addr",
                                                   decode(
                                                                                gom_e2b_r3_is_null_flavor(c_2_r_2_3),
                                                                                null,
                                                                                null,
                                                                                1,
                                                                                xmlelement("streetAddressLine",
                                                                                           xmlattributes(c_2_r_2_3 as "nullFlavor")),
                                                                                decode((
                                                                                                          case
                                                                                                              when c_2_r_4 = '5'
                                                                                                                   and l_reporterprivacy = 2
                                                                                                                   then
                                                                                                                  1
                                                                                                              else
                                                                                                                  l_reporterprivacy
                                                                                                          end
                                                                                                      ),
                                                                                       1,
                                                                                       xmlelement("streetAddressLine",
                                                                                                  xmlattributes('MSK' as "nullFlavor"
                                                                                                  )),
                                                                                       xmlelement("streetAddressLine", c_2_r_2_3))
                                                                            ),
                                                   decode(
                                                                                gom_e2b_r3_is_null_flavor(c_2_r_2_4),
                                                                                null,
                                                                                null,
                                                                                1,
                                                                                xmlelement("city",
                                                                                           xmlattributes(c_2_r_2_4 as "nullFlavor")),
                                                                                decode((
                                                                                                          case
                                                                                                              when c_2_r_4 = '5'
                                                                                                                   and l_reporterprivacy = 2
                                                                                                                   then
                                                                                                                  1
                                                                                                              else
                                                                                                                  l_reporterprivacy
                                                                                                          end
                                                                                                      ),
                                                                                       1,
                                                                                       xmlelement("city",
                                                                                                  xmlattributes('MSK' as "nullFlavor"
                                                                                                  )),
                                                                                       xmlelement("city", c_2_r_2_4))
                                                                            ),
                                                   case
                                                       when c_2_r_3 in('ES', 'IT') then
                                                                                        decode(
                                                                                            gom_e2b_r3_is_null_flavor(c_2_r_2_5),
                                                                                            null,
                                                                                            null,
                                                                                            1,
                                                                                            xmlelement("state",
                                                                                                       xmlattributes(c_2_r_2_5 as "nullFlavor"
                                                                                                       )),
                                                                                            xmlelement("state", c_2_r_2_5)
                                                                                        )
                                                       else
                                                           decode(
                                                                                            gom_e2b_r3_is_null_flavor(c_2_r_2_5),
                                                                                            null,
                                                                                            null,
                                                                                            1,
                                                                                            xmlelement("state",
                                                                                                       xmlattributes(c_2_r_2_5 as "nullFlavor"
                                                                                                       )),
                                                                                            decode((
                                                                                                case
                                                                                                    when c_2_r_4 = '5'
                                                                                                         and l_reporterprivacy = 2 then
                                                                                                        1
                                                                                                    else
                                                                                                        l_reporterprivacy
                                                                                                end
                                                                                            ),
                                                                                                   1,
                                                                                                   xmlelement("state",
                                                                                                              xmlattributes('MSK' as "nullFlavor"
                                                                                                              )),
                                                                                                   xmlelement("state", c_2_r_2_5))
                                                                                        )
                                                   end,
                                                   case
                                                       when c_2_r_3 in('ES', 'IT') then
                                                                                        decode(
                                                                                            gom_e2b_r3_is_null_flavor(c_2_r_2_6),
                                                                                            null,
                                                                                            null,
                                                                                            1,
                                                                                            xmlelement("postalCode",
                                                                                                       xmlattributes(c_2_r_2_6 as "nullFlavor"
                                                                                                       )),
                                                                                            xmlelement("postalCode", c_2_r_2_6)
                                                                                        )
                                                       else
                                                           decode(
                                                                                            gom_e2b_r3_is_null_flavor(c_2_r_2_6),
                                                                                            null,
                                                                                            null,
                                                                                            1,
                                                                                            xmlelement("postalCode",
                                                                                                       xmlattributes(c_2_r_2_6 as "nullFlavor"
                                                                                                       )),
                                                                                            decode((
                                                                                                case
                                                                                                    when c_2_r_4 = '5'
                                                                                                         and l_reporterprivacy = 2 then
                                                                                                        1
                                                                                                    else
                                                                                                        l_reporterprivacy
                                                                                                end
                                                                                            ),
                                                                                                   1,
                                                                                                   xmlelement("postalCode",
                                                                                                              xmlattributes('MSK' as "nullFlavor"
                                                                                                              )),
                                                                                                   xmlelement("postalCode", c_2_r_2_6
                                                                                                   ))
                                                                                        )
                                                   end
                                                                        )
                                           end,   
                                                /* End addr */
                                           decode(
                                                                gom_e2b_r3_is_null_flavor(c_2_r_2_7),
                                                                null,
                                                                null,
                                                                1,
                                                                xmlelement("telecom",
                                                                           xmlattributes(c_2_r_2_7 as "nullFlavor")),
                                                                decode((
                                                                                  case
                                                                                      when c_2_r_4 = '5'
                                                                                           and l_reporterprivacy = 2 then
                                                                                          1
                                                                                      else
                                                                                          l_reporterprivacy
                                                                                  end
                                                                              ),
                                                                       1,
                                                                       xmlelement("telecom",
                                                                                  xmlattributes('MSK' as "nullFlavor")),
                                                                       xmlelement("telecom",
                                                                                  xmlattributes('tel:'
                                                                                                || c_2_r_2_7 as "value")))
                                                            ),
                                           decode(
                                                                gom_e2b_r3_is_null_flavor(reporteremailaddress),
                                                                null,
                                                                null,
                                                                1,
                                                                xmlelement(
                                                                                  "telecom",
                                                                xmlattributes(
                                                                                      reporteremailaddress as "nullFlavor",
                                                                'mailto' as "value"
                                                                                  )
                                                                              ),
                                                                decode((
                                                                                  case
                                                                                      when c_2_r_4 = '5'
                                                                                           and l_reporterprivacy = 2 then
                                                                                          1
                                                                                      else
                                                                                          l_reporterprivacy
                                                                                  end
                                                                              ),
                                                                       1,
                                                                       xmlelement(
                                                                                  "telecom",
                                                                       xmlattributes(
                                                                                      'MSK' as "nullFlavor",
                                                                       'mailto' as "value"
                                                                                  )
                                                                              ),
                                                                       xmlelement("telecom",
                                                                                  xmlattributes('mailto:'
                                                                                                || reporteremailaddress as "value")))
                                                            ),
                                           xmlelement(
                                                                "assignedPerson",
                                           xmlattributes(
                                                                    'PSN' as "classCode",
                                           'INSTANCE' as "determinerCode"
                                                                ),
                                           case
                                               when c_2_r_1_1 is not null
                                                    or c_2_r_1_2 is not null
                                                    or c_2_r_1_3 is not null
                                                    or c_2_r_1_4 is not null then
                                                                            xmlelement(
                                                                                "name",
                                                   decode(
                                                                                    gom_e2b_r3_is_null_flavor(c_2_r_1_1),
                                                                                    null,
                                                                                    null,
                                                                                    1,
                                                                                    xmlelement("prefix",
                                                                                               xmlattributes(c_2_r_1_1 as "nullFlavor"
                                                                                               )),
                                                                                    decode((
                                                                                                                  case
                                                                                                                      when c_2_r_4 = '5'
                                                                                                                           and l_reporterprivacy = 2
                                                                                                                           then
                                                                                                                          1
                                                                                                                      else
                                                                                                                          l_reporterprivacy
                                                                                                                  end
                                                                                                              ),
                                                                                           1,
                                                                                           xmlelement("prefix",
                                                                                                      xmlattributes('MSK' as "nullFlavor"
                                                                                                      )),
                                                                                           xmlelement("prefix", c_2_r_1_1))
                                                                                ),
                                                   decode(
                                                                                    gom_e2b_r3_is_null_flavor(c_2_r_1_2),
                                                                                    null,
                                                                                    null,
                                                                                    1,
                                                                                    xmlelement("given",
                                                                                               xmlattributes(c_2_r_1_2 as "nullFlavor"
                                                                                               )),
                                                                                    decode((
                                                                                                                  case
                                                                                                                      when c_2_r_4 = '5'
                                                                                                                           and l_reporterprivacy = 2
                                                                                                                           then
                                                                                                                          1
                                                                                                                      else
                                                                                                                          l_reporterprivacy
                                                                                                                  end
                                                                                                              ),
                                                                                           1,
                                                                                           xmlelement("given",
                                                                                                      xmlattributes('MSK' as "nullFlavor"
                                                                                                      )),
                                                                                           xmlelement("given", c_2_r_1_2))
                                                                                ),
                                                   decode(
                                                                                    gom_e2b_r3_is_null_flavor(c_2_r_1_3),
                                                                                    null,
                                                                                    null,
                                                                                    1,
                                                                                    xmlelement("given",
                                                                                               xmlattributes(c_2_r_1_3 as "nullFlavor"
                                                                                               )),
                                                                                    decode((
                                                                                                                  case
                                                                                                                      when c_2_r_4 = '5'
                                                                                                                           and l_reporterprivacy = 2
                                                                                                                           then
                                                                                                                          1
                                                                                                                      else
                                                                                                                          l_reporterprivacy
                                                                                                                  end
                                                                                                              ),
                                                                                           1,
                                                                                           xmlelement("given",
                                                                                                      xmlattributes('MSK' as "nullFlavor"
                                                                                                      )),
                                                                                           xmlelement("given", c_2_r_1_3))
                                                                                ),
                                                   decode(
                                                                                    gom_e2b_r3_is_null_flavor(c_2_r_1_4),
                                                                                    null,
                                                                                    null,
                                                                                    1,
                                                                                    xmlelement("family",
                                                                                               xmlattributes(c_2_r_1_4 as "nullFlavor"
                                                                                               )),
                                                                                    decode((
                                                                                                                  case
                                                                                                                      when c_2_r_4 = '5'
                                                                                                                           and l_reporterprivacy = 2
                                                                                                                           then
                                                                                                                          1
                                                                                                                      else
                                                                                                                          l_reporterprivacy
                                                                                                                  end
                                                                                                              ),
                                                                                           1,
                                                                                           xmlelement("family",
                                                                                                      xmlattributes('MSK' as "nullFlavor"
                                                                                                      )),
                                                                                           xmlelement("family", c_2_r_1_4))
                                                                                )
                                                                            )
                                           end,   
                                                  /* End name */
                                           xmlelement(
                                                                    "asQualifiedEntity",
                                           xmlattributes(
                                                                        'QUAL' as "classCode"
                                                                    ),
                                           decode(
                                                                        gom_e2b_r3_is_null_flavor(c_2_r_4),
                                                                        1,
                                                                        xmlelement("code",
                                                                                   xmlattributes(c_2_r_4 as "nullFlavor")),
                                                                        xmlelement(
                                                                                                  "code",
                                                                        xmlattributes(
                                                                                                      rep_qual.lv_numval2 as "code",
                                                                        '2.16.840.1.113883.3.989.2.1.1.6' as "codeSystem",
                                                                        '2.0' as "codeSystemVersion"
                                                                                                  )
                                                                                              )
                                                                    )
                                                                ),   
                                                  /* End asQualifiedEntity */
                                           xmlelement(
                                                                    "asLocatedEntity",
                                           xmlattributes(
                                                                        'LOCE' as "classCode"
                                                                    ),
                                           xmlelement(
                                                                    "location",
                                           xmlattributes(
                                                                            'COUNTRY' as "classCode",
                                           'INSTANCE' as "determinerCode"
                                                                        ),
                                           case
                                               when c_2_r_5 = 1 then
                                                                                    xmlelement(
                                                                                        "code",
                                                   xmlattributes(
                                                                                            replace(c_2_r_3, 'XI', l_xireplace) as "code"
                                                                                            ,
                                                   '1.0.3166.1.2.2' as "codeSystem"
                                                                                        )
                                                                                    )
                                               else
                                                   decode(
                                                                                        gom_e2b_r3_is_null_flavor(c_2_r_3),
                                                                                        1,
                                                                                        xmlelement("code",
                                                                                                   xmlattributes(c_2_r_3 as "nullFlavor"
                                                                                                   )),
                                                                                        xmlelement(
                                                                                            "code",
                                                                                           xmlattributes(
                                                                                                replace(c_2_r_3, 'XI', l_xireplace) as
                                                                                                "code",
                                                                                           '1.0.3166.1.2.2' as "codeSystem"
                                                                                            )
                                                                                        )
                                                                                    )
                                           end
                                                                    )   
                                                    /* End location */
                                                                )   
                                                  /* End asLocatedEntity */
                                                            ),   
                                                /* End assignedPerson */
                                           xmlelement(
                                                                "representedOrganization",
                                           xmlattributes(
                                                                    'ORG' as "classCode",
                                           'INSTANCE' as "determinerCode"
                                                                ),
                                           decode(
                                                                    gom_e2b_r3_is_null_flavor(c_2_r_2_2),
                                                                    null,
                                                                    null,
                                                                    1,
                                                                    xmlelement("name",
                                                                               xmlattributes(c_2_r_2_2 as "nullFlavor")),
                                                                    decode((
                                                                                          case
                                                                                              when c_2_r_4 = '5'
                                                                                                   and l_reporterprivacy = 2 then
                                                                                                  1
                                                                                              else
                                                                                                  l_reporterprivacy
                                                                                          end
                                                                                      ),
                                                                           1,
                                                                           xmlelement("name",
                                                                                      xmlattributes('MSK' as "nullFlavor")),
                                                                           xmlelement("name", c_2_r_2_2))
                                                                ),
                                           xmlelement(
                                                                    "assignedEntity",
                                           xmlattributes(
                                                                        'ASSIGNED' as "classCode"
                                                                    ),
                                           xmlelement(
                                                                    "representedOrganization",
                                           xmlattributes(
                                                                            'ORG' as "classCode",
                                           'INSTANCE' as "determinerCode"
                                                                        ),
                                           decode(
                                                                            gom_e2b_r3_is_null_flavor(c_2_r_2_1),
                                                                            null,
                                                                            null,
                                                                            1,
                                                                            xmlelement("name",
                                                                                       xmlattributes(c_2_r_2_1 as "nullFlavor")),
                                                                            decode((
                                                                                                          case
                                                                                                              when c_2_r_4 = '5'
                                                                                                                   and l_reporterprivacy = 2
                                                                                                                   then
                                                                                                                  1
                                                                                                              else
                                                                                                                  l_reporterprivacy
                                                                                                          end
                                                                                                      ),
                                                                                   1,
                                                                                   xmlelement("name",
                                                                                              xmlattributes('MSK' as "nullFlavor")),
                                                                                   xmlelement("name", c_2_r_2_1))
                                                                        )
                                                                    )   
                                                    /* End representedOrganization */
                                                                )   
                                                  /* End assignedEntity */
                                                            )   
                                                /* End representedOrganization */
                                                        )   
                                              /* End assignedEntity */
                                                    )   
                                            /* End author */
                                                )   
                                          /* End controlActEvent */
                                            )   
                                        /* End subjectOf2 */
                                        )   
                                      /* End relatedInvestigation */
                                    )   
                                    /* End outboundRelationship */)
                                from
                                    gom_e2br3_c_2_r
                                    left join gom_lv rep_qual on lv_refid = 507
                                                                 and to_char(lv_numval1) = gom_e2br3_c_2_r.c_2_r_4 -- Qualification 
                                where
                                        gom_e2br3_c_2_r.master_id = gom_e2br3_c.master_id
                                    and gom_e2br3_c_2_r.revision = gom_e2br3_c.revision
                            ),   
                              /*  -------------------------------------------- SENDER OF REPORT ----------------------------------------- */
                            xmlelement(
                                "subjectOf1",
                                xmlattributes(
                                    'SUBJ' as "typeCode"
                                ),
                                xmlelement(
                                "controlActEvent",
                                    xmlattributes(
                                        'CACT' as "classCode",
                                        'EVN' as "moodCode"
                                    ),
                                    xmlelement(
                                "author",
                                        xmlattributes(
                                            'AUT' as "typeCode"
                                        ),
                                        xmlelement(
                                "assignedEntity",
                                            xmlattributes('ASSIGNED' as "classCode"),
                                            xmlelement(
                                                "code",
                                                xmlattributes( -- Sender type = Pharmaceutical company  
                                                    l_sendere2btype as "code",
                                                    '2.16.840.1.113883.3.989.2.1.1.7' as "codeSystem",
                                                    '2.0' as "codeSystemVersion"
                                                )
                                            ),
                                                case
                                                    when dest.e2b_streetaddress is not null
                                                         or dest.e2b_city is not null
                                                         or dest.e2b_state is not null
                                                         or dest.e2b_postcode is not null then
                                                        xmlelement(
                                                            "addr",
                                                                case
                                                                    when dest.e2b_streetaddress is not null then
                                                                        xmlelement(
                                                                            "streetAddressLine",
                                                                            dest.e2b_streetaddress
                                                                        )
                                                                end,
                                                                case
                                                                    when dest.e2b_city is not null then
                                                                        xmlelement(
                                                                            "city",
                                                                            dest.e2b_city
                                                                        )
                                                                end,
                                                                case
                                                                    when dest.e2b_state is not null then
                                                                        xmlelement(
                                                                            "state",
                                                                            dest.e2b_state
                                                                        )
                                                                end,
                                                                case
                                                                    when dest.e2b_postcode is not null then
                                                                        xmlelement(
                                                                            "postalCode",
                                                                            dest.e2b_postcode
                                                                        )
                                                                end
                                                        )
                                                end,   
                                      /* End addr */
                                                case
                                                    when dest.e2b_tel is not null then
                                                        xmlelement(
                                                            "telecom",
                                                            xmlattributes(
                                                                'tel:'
                                                                || dest.e2b_telcountrycode
                                                                || dest.e2b_tel
                                                                || dest.e2b_telextension as "value"
                                                            )  -- Updated per HLP-4822   
                                                        )
                                                end,
                                                case
                                                    when dest.e2b_fax is not null then
                                                        xmlelement(
                                                            "telecom",
                                                            xmlattributes(
                                                                'fax:'
                                                                || dest.e2b_faxcountrycode
                                                                || dest.e2b_fax
                                                                || dest.e2b_faxextension as "value"
                                                            )  -- Updated per HLP-4822   
                                                        )
                                                end,
                                                case
                                                    when dest.e2b_emailaddress is not null then
                                                        xmlelement(
                                                            "telecom",
                                                            xmlattributes(
                                                                'mailto:' || dest.e2b_emailaddress as "value"
                                                            ) -- updated per HLP-4822   
                                                        )
                                                end,
                                                case
                                                    when dest.e2b_title is not null
                                                         or dest.e2b_givenname is not null
                                                         or dest.e2b_middlename is not null
                                                         or dest.e2b_familyname is not null
                                                         or dest.e2b_countrycode is not null then
                                                        xmlelement(
                                                            "assignedPerson",
                                                            xmlattributes(
                                                                'PSN' as "classCode",
                                                                'INSTANCE' as "determinerCode"
                                                            ),
                                                                case
                                                                    when dest.e2b_title is not null
                                                                         or dest.e2b_givenname is not null
                                                                         or dest.e2b_middlename is not null
                                                                         or dest.e2b_familyname is not null then
                                                                        xmlelement(
                                                                            "name",
                                                                                case
                                                                                    when dest.e2b_title is not null then
                                                                                        xmlelement(
                                                                                            "prefix",
                                                                                            dest.e2b_title
                                                                                        )
                                                                                end,
                                                                                case
                                                                                    when dest.e2b_givenname is not null then
                                                                                        xmlelement(
                                                                                            "given",
                                                                                            dest.e2b_givenname
                                                                                        )
                                                                                end,
                                                                                case
                                                                                    when dest.e2b_middlename is not null then
                                                                                        xmlelement(
                                                                                            "given",
                                                                                            dest.e2b_middlename
                                                                                        )
                                                                                end,
                                                                                case
                                                                                    when dest.e2b_familyname is not null then
                                                                                        xmlelement(
                                                                                            "family",
                                                                                            dest.e2b_familyname
                                                                                        )
                                                                                end
                                                                        )
                                                                end,   
                                        /* End name  */
                                                                case
                                                                    when dest.e2b_countrycode is not null then
                                                                        xmlelement(
                                                                            "asLocatedEntity",
                                                                            xmlattributes(
                                                                                'LOCE' as "classCode"
                                                                            ),
                                                                            xmlelement(
                                                                            "location",
                                                                                xmlattributes(
                                                                                    'COUNTRY' as "classCode",
                                                                                    'INSTANCE' as "determinerCode"
                                                                                ),
                                                                                xmlelement(
                                                                            "code",
                                                                                    xmlattributes(
                                                                                        replace(dest.e2b_countrycode, 'XI', l_xireplace
                                                                                        ) as "code",
                                                                                        '1.0.3166.1.2.2' as "codeSystem"
                                                                                    )
                                                                                )
                                                                            )   
                                          /* End location */
                                                                        )
                                                                end  
                                        /* End asLocatedEntity */
                                                        )
                                                end,   
                                      /* End assignedPerson  */
                                            xmlelement(
                                                "representedOrganization",
                                                xmlattributes(
                                                    'ORG' as "classCode",
                                                    'INSTANCE' as "determinerCode"
                                                ),
                                                xmlelement(
                                                    "name",
                                                    dest.e2b_department
                                                ),
                                                xmlelement(
                                                    "assignedEntity",
                                                    xmlattributes(
                                                        'ASSIGNED' as "classCode"
                                                    ),
                                                    xmlelement(
                                                    "representedOrganization",
                                                        xmlattributes(
                                                            'ORG' as "classCode",
                                                            'INSTANCE' as "determinerCode"
                                                        ),
                                                            case
                                                                when dest.e2b_organization is not null then
                                                                    xmlelement(
                                                                        "name",
                                                                        dest.e2b_organization
                                                                    )
                                                            end
                                                    )   
                                          /* End representedOrganization */
                                                )   
                                        /* End assignedEntity */
                                            )   
                                      /* End representedOrganization */
                                        )   
                                    /* End assignedEntity */
                                    )   
                                  /* End author */
                                )   
                                /* End controlActEvent */
                            ),   
                              /* End subjectOf1 */   
                              /* ------------------------- SOURCES OF THE CASE IDENTIFIER ------------------------------ */

                            (
                                select
                                    xmlagg(xmlelement(
                                        "subjectOf1",
                                           xmlattributes(
                                            'SUBJ' as "typeCode"
                                        ),
                                           xmlelement(
                                        "controlActEvent",
                                           xmlattributes(
                                                'CACT' as "classCode",
                                           'EVN' as "moodCode"
                                            ),
                                           xmlelement(
                                        "id",
                                           xmlattributes(
                                                    c_1_9_1_r_1 as "assigningAuthorityName",
                                           c_1_9_1_r_2 as "extension",
                                           '2.16.840.1.113883.3.989.2.1.3.3' as "root"
                                                )
                                            )
                                        )   
                                      /* End controlActEvent */
                                    )   
                                    /* End subjectOf1 */)
                                from
                                    gom_e2br3_c_1_9_1_r
                                where
                                        gom_e2br3_c_1_9_1_r.master_id = gom_e2br3_c.master_id
                                    and gom_e2br3_c_1_9_1_r.revision = gom_e2br3_c.revision
                            ),   
                              /* ------------------------------------- TYPE OF REPORT ---------------------------- */
                            xmlelement(
                                "subjectOf2",
                                xmlattributes(
                                    'SUBJ' as "typeCode"
                                ),
                                xmlelement(
                                "investigationCharacteristic",
                                    xmlattributes(
                                        'OBS' as "classCode",
                                        'EVN' as "moodCode"
                                    ),
                                    xmlelement(
                                        "code",
                                        xmlattributes(
                                            '1' as "code",
                                            '2.16.840.1.113883.3.989.2.1.1.23' as "codeSystem",
                                            '1.0' as "codeSystemVersion",
                                            'ichReportType' as "displayName"
                                        )
                                    ),
                                    xmlelement(
                                        "value",
                                        xmlattributes(
                                            'CE' as "xsi:type",
                                            c_1_3 as "code",
                                            '2.16.840.1.113883.3.989.2.1.1.2' as "codeSystem",
                                            '2.0' as "codeSystemVersion"
                                        )
                                    )
                                )   
                                /* End investigationCharacteristic */
                            ),   
                              /* subjectOf2 */
                            xmlelement(
                                "subjectOf2",
                                xmlattributes(
                                    'SUBJ' as "typeCode"
                                ),
                                xmlelement(
                                "investigationCharacteristic",
                                    xmlattributes(
                                        'OBS' as "classCode",
                                        'EVN' as "moodCode"
                                    ),
                                    xmlelement(
                                        "code",
                                        xmlattributes(
                                            '2' as "code",
                                            '2.16.840.1.113883.3.989.2.1.1.23' as "codeSystem",
                                            '1.0' as "codeSystemVersion",
                                            'otherCaseIds' as "displayName"
                                        )
                                    ),
                                    gom_e2b_r3_get_bl_element(
                                        p_type  => 'BL',
                                        p_value => c_1_9_1
                                    ) -- This element is mandatory - if not available, sent UNK nullflavor     
                                )   
                                /* investigationCharacteristic */
                            ),   
                              /* subjectOf2 */
                                case
                                    when c_1_11_1 is not null then
                                        xmlelement(
                                            "subjectOf2",
                                            xmlattributes(
                                                'SUBJ' as "typeCode"
                                            ),
                                            xmlelement(
                                            "investigationCharacteristic",
                                                xmlattributes(
                                                    'OBS' as "classCode",
                                                    'EVN' as "moodCode"
                                                ),
                                                xmlelement(
                                                    "code",
                                                    xmlattributes(
                                                        '3' as "code",
                                                        '2.16.840.1.113883.3.989.2.1.1.23' as "codeSystem",
                                                        '1.0' as "codeSystemVersion",
                                                        'nullificationAmendmentCode' as "displayName"
                                                    )
                                                ),
                                                xmlelement(
                                                    "value",
                                                    xmlattributes(
                                                        'CE' as "xsi:type",
                                                        c_1_11_1 as "code",
                                                        '2.16.840.1.113883.3.989.2.1.1.5' as "codeSystem",
                                                        '2.0' as "codeSystemVersion"
                                                    )
                                                )
                                            )   
                                /* investigationCharacteristic */
                                        )
                                end,
                                case
                                    when c_1_11_2 is not null then  
                              /* subjectOf2 */
                                        xmlelement(
                                            "subjectOf2",
                                            xmlattributes(
                                                'SUBJ' as "typeCode"
                                            ),
                                            xmlelement(
                                            "investigationCharacteristic",
                                                xmlattributes(
                                                    'OBS' as "classCode",
                                                    'EVN' as "moodCode"
                                                ),
                                                xmlelement(
                                                    "code",
                                                    xmlattributes(
                                                        '4' as "code",
                                                        '2.16.840.1.113883.3.989.2.1.1.23' as "codeSystem",
                                                        '1.0' as "codeSystemVersion",
                                                        'nullificationAmendmentReason' as "displayName"
                                                    )
                                                ),
                                                xmlelement(
                                                    "value",
                                                    xmlattributes(
                                                        'CE' as "xsi:type"
                                                    ),
                                                    xmlelement(
                                                    "originalText",
                                                    c_1_11_2
                                                    )
                                                )   
                                  /* value */
                                            )   
                                /* investigationCharacteristic */
                                        )
                                end  
                              /* subjectOf2 */
                        ) 
                            /* End investigationEvent */
                    )   
                          /* End Subject */
                )   
                      /* End controlActProcess  */
            ),   
                    /* End PORR_IN049016UV */   

                    /* sender */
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
                            l_receiver_identifier as "extension", /* N.1.4  */
                            '2.16.840.1.113883.3.989.2.1.3.14' as "root"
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
                        xmlattributes(
                            p_senderidentifier as "extension", /* N.1.3 */
                            '2.16.840.1.113883.3.989.2.1.3.13' as "root"
                        )
                    )
                )
            )
        ) e2b
    into l_xmldoc
    from
        gom_e2br3_c   
                  -- Receive and sender details  
        left join gom_process_master gmo
        left join gom_orgentities    dest on dest.orgentities_id = gmo.master_id
                                          and dest.revision = gmo.revision on gmo.master_id = p_sender_destination_id
                                                                              and gmo.current_revision = 1  

                  -- Section D  
        left join gom_e2br3_d on gom_e2br3_d.master_id = gom_e2br3_c.master_id
                                 and gom_e2br3_d.revision = gom_e2br3_c.revision
        left join gom_e2br3_h on gom_e2br3_h.master_id = gom_e2br3_c.master_id
                                 and gom_e2br3_h.revision = gom_e2br3_c.revision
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
                || '. Error in line: '
                || $$plsql_line
            )
        into l_xmldoc
        from
            dual;

        return l_xmldoc;
end;
/

