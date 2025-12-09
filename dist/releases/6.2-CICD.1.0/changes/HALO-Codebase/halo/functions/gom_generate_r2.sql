-- liquibase formatted sql
-- changeset HALO:1764324121358 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_generate_r2.sql
-- sqlcl_snapshot src/database/halo/functions/gom_generate_r2.sql:null:2309fde6ee40ad3367c1d65e564b2901167dc0a6:create

create or replace function halo.gom_generate_r2 (
    p_master_id               number,
    p_sender                  varchar2,
    p_receiver                varchar2,
    p_messagenum              number,
    p_blinding                number default null,
    p_privacy                 number default 1,
    p_rep_destination_id      number default null,
    p_reporttype              varchar2 default 'ichicsr',
    p_sender_id               number default null,
    p_primaryproductid        number default null,
    p_primaryproducttradename varchar2 default null,
    p_primaryproductauthno    varchar2 default null,
    p_expedited               varchar2
) return clob as       
       
/******************************************************************************************************************       
File Name     : GOM_GENERATE_R2       
Purpose       : To generate R2 XML to support combination product reporting to FDA (Ref. icsr-xml-v2.2.dtd)       
Input         : MASTER_ID, SENDER AND RECIVER from ICSR workflow       
Output        : R2 XML       
Created By    : Kranthi Kishore Gandla       
Last modified : Version-1, Kranthi Kishore Gandla, 09-Aug-2020     
Last modified : Version-2, Shobha Kashyap, 16-Aug-2020  - Drug,Summary,Test section has been added   
Last modified : Version-3, Peter Stroyer Pallesen, 08-Sep-2020 - Added p_messagenum parameter to set messagenumber from the generation procedure 
Last modified : Version-4, Peter Stroyer Pallesen, 09-Sep-2020 - Added privacy flag 
Last MOdified : Version 5, SHobha Kashyap,10-Sep-2020 - Added Revision filter for C.1.1 tag and Privacy Logic added  
Last Modified :  Version 6, Shobha Kashyap, 15-Sep-2020 - Added substr of 35 char to Drug assessment result and method 
Last Modified : Version 7, Shobha Kashyap, 05-Nov-2020 (HALO 2.3.0.1) 
Last Modified : Version 8, Peter Stroyer Pallesen, 05-Nov-2020 - Added p_reporttype (HALO 2.3.1) 
                Version 9, Peter Stroyer Pallesen, 23-Nov-2020 - Updated default logic for patientautopsyyesno (null instead of 3 if the element is blank) 
                Version 10, Peter Stroyer Pallesen, 09-Feb-2021 - Products updated to exclude products without a valid drug type code (G.K.1) 
                Version 11, Peter Stroyer Pallesen, 25-Feb-2021 - companynumb updated to avoid generation when authoritynumb is populated 
                Version 12, Peter Stroyer Pallesen, 25-Feb-2021 - v_medicallyconfirm extended to NUMBER(10)  
                Version 13, Peter Stroyer Pallesen, 25-Feb-2021 - reactionstartdateformat and reactionenddateformat updated to avoid export when the date value is a nullflavour 
                Version 14, Peter Stroyer Pallesen, 26-Feb-2021 - D_9_2_R_1B and D_9_2_R_1A swapped (Patient Death version and code) 
                Version 15, Peter Stroyer Pallesen, 03-Mar-2021 - Updated to use the Submission form version as safetyreportversion instead of the record revision 
                Version 16, Peter Stroyer Pallesen, 04-Mar-2021 - Updated logic for authoritynumber and companynumber 
                Version 17, Peter Stroyer Pallesen, 29-03-2021 - Updated logic for H.1, H.2 and H.4 to replace invalid characters according to code list 150. 
                Version 18, Peter Stroyer Pallesen, 29-03-2021 - Updated logic to support Norhtern Ireland (replacing XI > GB country codes), E_I_9, C_2_R_3, C_3_4_5, receivercountrycode, G_K_2_4, G_K_3_2 
                Version 19, Peter Stroyer Pallesen, 24-04-2021 - Updated logic to send Test MeddRA instead of Test Name CSSERVICE-137322 
                Version 20, Peter Stroyer Pallesen, 04-05-2021 - Removed the user of truex 
                Version 21, Peter Stroyer Pallesen, 28-08-2021 - JIRA VAL-37: Updated to use GOM_ATTACHMENT for literature references 
                Version 22, Peter Stroyer Pallesen, 15-11-2021 - Updated to align with changes to gom_orgentities (reporting destination details) - JIRA HLP-233
                Version 23, Peter Stroyer Pallesen, 24-03-2022 - JIRA HLP-679 Updated C_2_R_4 to use code list lookup value (Reporter qualification) to support custom (non-R3) (HALO 4.0)
                Version 23, PSP, 04-04-2022 - Updated p_sender to p_sender_id (bug fix) in section retrieving sender details, updated logic for g_k_4_r_10_1 and g_k_4_r_11_1 code lists to translate from EDQM to ICH
                Version 23.1 PSP, 10-05-2022 - Added use of local tradename for the primary suspect (taken from the submission record License ID field). Parameters: p_primaryProductID and p_primaryProductTradeName  JIRA-HLP-448
                Version 23.2 Peter Stroyer Pallesen, 09-06-2022 - JIRA HLP-1361 (added local auth no. - p_primaryProductAuthNo) 
                Version 23.3 PSP, 05-07-2023 - Added meddra version and language to the llt query for events
                Version 23.4 PSP, 07-08-2023, JIRA HLP-https://insife.atlassian.net/browse/HLP-4617 - added handling of unk nullflavor in f.r.1
                Version 23.5 VK,  30-01-2024, HLP-7897 Bugfix for literature record count datatyoe
                Version 23.6 VK,  08-05-2024, HLP-9069 Wrapped meddra version to append .0 if saved as a round number
                Version 24.0 VK,  22-11-2024, HLP-11033 Changed the VARCHAR2 variable definitions to be specified in chars not bytes to allow for special characters
                Version 24.0 VK,  22-11-2024, HLP-11071 Fixed filtering on drugrecurrence section to filter for record revision

******************************************************************************************************************/       
/******************************************************************************************************************   
-- Kranthi , Updated as per testing comments, 23-Sep-2020 
--messageformatversion updated 2.1 as part of Argus Import. However this will be updated to 2.2 for combinational products DTD 
--messageformatrelease updated 2.0 as part of Argus Import. However this will be updated to 2.1 for combinational products DTD 
-- All combinational product fields are comments for testing purpose. upon successful testing for XML with out combination product fields these will be un commented. 
-- commented v_combinationproductreport AS "combinationproductreport", 
-- updated the position --  v_linkreportnumb AS "linkreportnumb",  
-- commented  -- substr(reporteremailaddress,1,100) AS "reporteremailaddress",  
-- commented deviceproblemandevaluation, manufacturer sections 
-- updated reporttype to take the value from master_type if c.1.3 is null 
-- Added 
(select LV_CHARVAL2 from GOM_LV WHERE LV_REFID=512 and to_number(LV_CHARVAL2) = GK4.G_K_4_R_10_1_CODELIST) AS "drugadministrationroute",  
(select LV_CHARVAL2 from GOM_LV WHERE LV_REFID=512 and to_number(LV_CHARVAL2) = GK4.G_K_4_R_11_1_CODELIST) AS "drugparadministration", 
-- commented SELECT decode(C_1_7,'true',1,'false',2,'NI','NI','5',5,'4',4,null)  INTO v_fulfillexpeditecriteria FROM gom_e2br3_c  WHERE master_id=p_master_id and revision=v_safetyreportversion;   
Need to be added for combinational product XML. 
-- Privacy removed for <patientsex> 
SHK : added c.revision=m.revision for C.1.3 tag 
--            23.2 Peter Stroyer Pallesen, 15-05-2022 - Added updates for JIRA HLP-448 (EU legislation update - local label)
--            23.3 PSP,  HLP-8973, 03-05-2024, Updated decoding of d.1 and d.5 to match ICH business rules  
******************************************************************************************************************/
    v_final_r2                     clob;
    v_temp                         clob;
    v_count                        number;
    v_errorstring                  clob;
    v_dtd                          varchar2(200 char);
    v_encoding                     varchar2(50 char);
    v_messagenum                   varchar2(100 char);
    v_safetyreportversion          varchar2(3 char);
    v_e2b_report_version           varchar2(3 char);
    v_safetyreportid               varchar2(100 char);
    v_primarysourcecountry         varchar2(2 char);
    v_reporttype                   number(1);
    v_serious                      number(1);
    v_seriousnessdeath             number(1);
    v_seriousnesslifethreatening   number(1);
    v_seriousnesshospitalization   number(1);
    v_seriousnessdisabling         number(1);
    v_seriousnesscongenitalanomali number(1);
    v_seriousnessother             number(1);
    v_receivedate                  number(8);
    v_receiptdate                  number(8);
    v_additionaldocument           varchar2(5 char);
    v_additionaldocument_lit       varchar2(5 char);
    v_documentlist_temp            varchar2(4000 char);
    v_documentlist                 varchar2(100 char);
    v_documentlist_lit             varchar2(100 char);
    v_fulfillexpeditecriteria      varchar2(5 char);
    v_authority_company_numb       varchar2(100 char);
    v_first_sender                 number;
    v_duplicate                    number(1);
    v_casenullification            number(1);
    v_nullificationreason          varchar2(200 char);
    v_combinationproductreport     number(10);
    v_duplicatesource              varchar2(50 char);
    v_duplicatenumb                varchar2(100 char);
    v_linkreportnumb               varchar2(100 char);
    v_medicallyconfirm             number(10);
    v_literaturereference          varchar2(4000 char);
    v_medicalhistoryepisode        number(2);
    v_senderorreceiver             number(2);
    v_patientpastdrugtherapy       number(2);
    v_parentpastdrugtherapy        number(2);
    v_patientdeathcause            number(2);
    v_patientautopsy               number(2);
    v_parentmedicalhistoryepisode  number(2);
    v_reactionmeddrapt             varchar2(30 char);
    v_reactionfirsttime            number(5);
    v_reactionfirsttimeunit        varchar2(10 char);
    v_reactionlasttime             number(5);
    v_reactionlasttimeunit         varchar2(10 char);
    v_summary_temp                 clob;
    v_lab                          number(5);
    v_drug_temp                    clob;
    v_gk_id                        number(5);
    l_caseblindingstatus           varchar2(100 char);
begin
    v_messagenum := p_messagenum; 
 
  -- Get version of the submission record (dedicated field on the submission details form) 
    begin
        select
            child_num_17
        into v_e2b_report_version
        from
            gom_process_child
        where
                page_id = 116
            and child_current_revision = 1
            and child_id = gom_get_instance_master_id(p_messagenum);

    exception
        when others then
            v_e2b_report_version := 0;
    end; 
 
  -- Record revision 
    select
        max(revision)
    into v_safetyreportversion
    from
        gom_process_master
    where
        master_id = p_master_id;

    begin
        select
            lv_charval2,
            lv_charval3
        into
            v_dtd,
            v_encoding
        from
            gom_lv
        where
                lv_refid = 550
            and lv_charval1 = p_receiver
            and lv_charval2 is not null
            and lv_charval3 is not null;

        v_final_r2 := '<ichicsr lang="en">';
    exception
        when no_data_found then
            return '<Error>No DTD or Encoding information Found for Receiver - '
                   || p_master_id
                   || ' In configuration table'
                   || substr(sqlerrm, 1, 1000)
                   || '</Error>';
    end;

    v_final_r2 := '<ichicsr lang="en">';
    select
        xmlelement(
            "ichicsrmessageheader",
            '',
            xmlelement(
                "messagetype",
                p_reporttype
            ),
            xmlelement(
                "messageformatversion",
                '2.1'
            ),
            xmlelement(
                "messageformatrelease",
                '2.0'
            ),
            xmlelement(
                "messagenumb",
                v_messagenum
            ),
            xmlelement(
                "messagesenderidentifier",
                p_sender
            ),
            xmlelement(
                "messagereceiveridentifier",
                p_receiver
            ),
            xmlelement(
                "messagedateformat",
                204
            ),
            xmlelement(
                "messagedate",
                to_char(current_date, 'YYYYMMDDHH24MISS')
            )
        ).getclobval()
    into v_temp
    from
        dual;

    v_final_r2 := v_final_r2 || v_temp;
    v_final_r2 := v_final_r2 || '<safetyreport>';
    begin
        select
            replace(e_i_9, 'XI', 'GB')
        into v_primarysourcecountry
        from
            gom_e2br3_e
        where
            e_i_9 is not null
            and master_id = p_master_id
            and revision = v_safetyreportversion
            and rownum = 1
        order by
            id;

        if v_primarysourcecountry is null then
            return '<Error>No primary source country found for the case : '
                   || p_master_id
                   || '. Add country of occurance in Events</Error>';
        end if;
        select
            c_1_1
        into v_safetyreportid
        from
            gom_e2br3_c
        where
                master_id = p_master_id
            and revision = v_safetyreportversion;

    exception
        when no_data_found then
            return '<Error>No primary source country found for the case :  '
                   || p_master_id
                   || ' '
                   || substr(sqlerrm, 1, 1000)
                   || '</Error>';
    end;

    begin
        select
            nvl(c_1_3,
                decode(master_type, 100042, 1, 100041, 2,
                       100278, 3, 100279, 4))
        into v_reporttype
        from
            gom_e2br3_c        c,
            gom_process_master m
        where
                c.master_id = m.master_id
            and c.revision = m.revision
            and c.master_id = p_master_id
            and c.revision = v_safetyreportversion;

    exception
        when no_data_found then
            return '<Error>No reporttype found for the case : '
                   || p_master_id
                   || ' '
                   || substr(sqlerrm, 1, 1000)
                   || '</Error>';
    end;

    begin
        select
            count(*)
        into v_count
        from
            gom_e2br3_e
        where
            ( e_i_3_2a = 'true'
              or e_i_3_2a = 'true'
              or e_i_3_2b = 'true'
              or e_i_3_2c = 'true'
              or e_i_3_2d = 'true'
              or e_i_3_2e = 'true'
              or e_i_3_2f = 'true' )
            and master_id = p_master_id
            and revision = v_safetyreportversion;

        if v_count > 0 then
            v_serious := 1;
        else
            v_serious := 2;
        end if;                   
 
            --To handle mutiple events       

        select
            count(*)
        into v_count
        from
            gom_e2br3_e
        where
            ( e_i_3_2a = 'true' )
            and master_id = p_master_id
            and revision = v_safetyreportversion;

        if v_count > 0 then
            v_seriousnessdeath := 1;
            select
                count(*)
            into v_count
            from
                gom_e2br3_e
            where
                ( e_i_3_2a = 'false' )
                and master_id = p_master_id
                and revision = v_safetyreportversion;

        elsif v_count > 0 then
            v_seriousnessdeath := 2;
        else
            v_seriousnessdeath := null;
        end if;

        select
            count(*)
        into v_count
        from
            gom_e2br3_e
        where
            ( e_i_3_2b = 'true' )
            and master_id = p_master_id
            and revision = v_safetyreportversion;

        if v_count > 0 then
            v_seriousnesslifethreatening := 1;
            select
                count(*)
            into v_count
            from
                gom_e2br3_e
            where
                ( e_i_3_2b = 'false' )
                and master_id = p_master_id
                and revision = v_safetyreportversion;

        elsif v_count > 0 then
            v_seriousnesslifethreatening := 2;
        else
            v_seriousnesslifethreatening := null;
        end if;

        select
            count(*)
        into v_count
        from
            gom_e2br3_e
        where
            ( e_i_3_2c = 'true' )
            and master_id = p_master_id
            and revision = v_safetyreportversion;

        if v_count > 0 then
            v_seriousnesshospitalization := 1;
            select
                count(*)
            into v_count
            from
                gom_e2br3_e
            where
                ( e_i_3_2c = 'false' )
                and master_id = p_master_id
                and revision = v_safetyreportversion;

        elsif v_count > 0 then
            v_seriousnesshospitalization := 2;
        else
            v_seriousnesshospitalization := null;
        end if;

        select
            count(*)
        into v_count
        from
            gom_e2br3_e
        where
            ( e_i_3_2d = 'true' )
            and master_id = p_master_id
            and revision = v_safetyreportversion;

        if v_count > 0 then
            v_seriousnessdisabling := 1;
            select
                count(*)
            into v_count
            from
                gom_e2br3_e
            where
                ( e_i_3_2d = 'false' )
                and master_id = p_master_id
                and revision = v_safetyreportversion;

        elsif v_count > 0 then
            v_seriousnessdisabling := 2;
        else
            v_seriousnessdisabling := null;
        end if;

        select
            count(*)
        into v_count
        from
            gom_e2br3_e
        where
            ( e_i_3_2e = 'true' )
            and master_id = p_master_id
            and revision = v_safetyreportversion;

        if v_count > 0 then
            v_seriousnesscongenitalanomali := 1;
            select
                count(*)
            into v_count
            from
                gom_e2br3_e
            where
                ( e_i_3_2e = 'false' )
                and master_id = p_master_id
                and revision = v_safetyreportversion;

        elsif v_count > 0 then
            v_seriousnesscongenitalanomali := 2;
        else
            v_seriousnesscongenitalanomali := null;
        end if;

        select
            count(*)
        into v_count
        from
            gom_e2br3_e
        where
            ( e_i_3_2f = 'true' )
            and master_id = p_master_id
            and revision = v_safetyreportversion;

        if v_count > 0 then
            v_seriousnessother := 1;
            select
                count(*)
            into v_count
            from
                gom_e2br3_e
            where
                ( e_i_3_2f = 'false' )
                and master_id = p_master_id
                and revision = v_safetyreportversion;

        elsif v_count > 0 then
            v_seriousnessother := 2;
        else
            v_seriousnessother := null;
        end if;

    exception
        when no_data_found then
            return '<Error>No Events seriousness data found for the case : '
                   || p_master_id
                   || ' '
                   || substr(sqlerrm, 1, 1000)
                   || '</Error>';
    end;

    begin
        select
            c_1_4,
            c_1_5
        into
            v_receivedate,
            v_receiptdate
        from
            gom_e2br3_c
        where
                master_id = p_master_id
            and revision = v_safetyreportversion;

    exception
        when no_data_found then
            return '<Error>No receivedate and receiptdate found for the case : '
                   || p_master_id
                   || ' '
                   || substr(sqlerrm, 1, 1000)
                   || '</Error>';
    end;

    begin
        select
            decode(c_1_6_1, 'true', 1, 'false', 2,
                   null)
        into v_additionaldocument
        from
            gom_e2br3_c
        where
                master_id = p_master_id
            and revision = v_safetyreportversion;

        if v_additionaldocument = 1 then
            select
                count(*)
            into v_documentlist
            from
                gom_attachment
            where
                    master_id = p_master_id
                and revision = v_safetyreportversion
                and comments = 2;

            select
                count(*)
            into v_documentlist_lit
            from
                gom_attachment
            where
                    master_id = p_master_id
                and revision = v_safetyreportversion
                and comments = 1;

            if ( v_documentlist > 0 )
            or ( v_documentlist_lit > 0 ) then
                select
                    listagg(a.doc, '; ') within group(
                    order by
                        a.doc
                    )
                into v_documentlist_temp
                from
                    (
                        select
                            master_id,
                            title as doc
                        from
                            gom_attachment
                        where
                                master_id = p_master_id
                            and v_safetyreportversion = revision
                            and comments = 1
                        union
                        select
                            master_id,
                            title as doc
                        from
                            gom_attachment
                        where
                                master_id = p_master_id
                            and v_safetyreportversion = revision
                            and comments = 2
                    ) a;

            end if;

        end if;

        v_documentlist := substr(v_documentlist_temp, 1, 99);
    exception
        when no_data_found then
            return '<Error>No additionaldocument and documentlist found for the case : '
                   || p_master_id
                   || ' '
                   || substr(sqlerrm, 1, 1000)
                   || '</Error>';
    end;

    begin  
 
       -- SELECT decode(C_1_7,'true',1,'false',2,'NI','NI','5',5,'4',4,null)  INTO v_fulfillexpeditecriteria FROM gom_e2br3_c  WHERE master_id=p_master_id and revision=v_safetyreportversion;       
        select
            decode(c_1_7, 'true', 1, 'false', 2,
                   null)
        into v_fulfillexpeditecriteria
        from
            gom_e2br3_c
        where
                master_id = p_master_id
            and revision = v_safetyreportversion;

        select
            c_1_8_1,
            c_1_8_2
        into
            v_authority_company_numb,
            v_first_sender
        from
            gom_e2br3_c
        where
                master_id = p_master_id
            and revision = v_safetyreportversion;

        select
            decode(c_1_9_1, 'true', 1, null)
        into v_duplicate
        from
            gom_e2br3_c
        where
                master_id = p_master_id
            and revision = v_safetyreportversion;

        select
            decode(c_1_11_1, '1', 1, null)
        into v_casenullification
        from
            gom_e2br3_c
        where
                master_id = p_master_id
            and revision = v_safetyreportversion;

        if v_casenullification = 1 then
            select
                substr(c_1_11_2, 1, 200)
            into v_nullificationreason
            from
                gom_e2br3_c
            where
                    master_id = p_master_id
                and revision = v_safetyreportversion;

        else
            v_nullificationreason := null;
        end if;

        select
            count(*)
        into v_combinationproductreport
        from
            gom_e2br3_g_k
        where
                master_id = p_master_id
            and revision = v_safetyreportversion
            and product_type = 4;

        if v_combinationproductreport > 0 then
            v_combinationproductreport := 1;
        else
            v_combinationproductreport := 2;
        end if;

        select
            count(*)
        into v_medicallyconfirm
        from
            gom_e2br3_e
        where
                master_id = p_master_id
            and revision = v_safetyreportversion
            and e_i_8 = 'true';

        if v_medicallyconfirm > 0 then
            v_medicallyconfirm := 1;
        else
            v_medicallyconfirm := 2;
        end if;

        select
            xmlforest(v_e2b_report_version as "safetyreportversion",
            v_safetyreportid as "safetyreportid",
            v_primarysourcecountry as "primarysourcecountry",
            v_primarysourcecountry as "occurcountry",
            102 as "transmissiondateformat",
            to_char(current_date, 'YYYYMMDD') as "transmissiondate",
            v_reporttype as "reporttype",
            v_serious as "serious",
            v_seriousnessdeath as "seriousnessdeath",
            v_seriousnesslifethreatening as "seriousnesslifethreatening",
            v_seriousnesshospitalization as "seriousnesshospitalization",
            v_seriousnessdisabling as "seriousnessdisabling",
            v_seriousnesscongenitalanomali as "seriousnesscongenitalanomali",
            v_seriousnessother as "seriousnessother",
            102 as "receivedateformat",
            v_receivedate as "receivedate",
            102 as "receiptdateformat",
            v_receiptdate as "receiptdate",
            v_additionaldocument as "additionaldocument",
            v_documentlist as "documentlist",
            p_expedited as "fulfillexpeditecriteria",
            decode(v_first_sender, 1, v_authority_company_numb, null) as "authoritynumb",
            decode(v_first_sender,
                   1,
                   null,
                   nvl(v_authority_company_numb, v_safetyreportid)) as "companynumb",
            v_duplicate as "duplicate",       
         --  v_linkreportnumb AS "linkreportnumb",       
            v_casenullification as "casenullification",
            v_nullificationreason as "nullificationreason",       
         --   v_combinationproductreport AS "combinationproductreport",       
            v_medicallyconfirm as "medicallyconfirm").getclobval()
        into v_temp
        from
            dual;

        v_final_r2 := v_final_r2 || v_temp;
    exception
        when no_data_found then
            return '<Error>Issue in safety report for the case : '
                   || p_master_id
                   || ' '
                   || substr(sqlerrm, 1, 1000)
                   || '</Error>';
    end;

    begin
        if v_duplicate = 1 then
            select
                count(*)
            into v_duplicatesource
            from
                gom_e2br3_c_1_9_1_r
            where
                    master_id = p_master_id
                and revision = v_safetyreportversion;

            if v_duplicatesource > 0 then
                select
                    xmlagg(xmlforest(xmlforest(c_1_9_1_r_1 as "duplicatesource",
                           c_1_9_1_r_2 as "duplicatenumb") as "reportduplicate")).getclobval()
                into v_temp
                from
                    gom_e2br3_c_1_9_1_r
                where
                        master_id = p_master_id
                    and revision = v_safetyreportversion;

            else
                v_temp := null;
            end if;

            v_final_r2 := v_final_r2 || v_temp;
        end if;
    exception
        when others then
            v_errorstring := '<Error>Issue in duplicatesource information for the case : '
                             || p_master_id
                             || ' '
                             || substr(sqlerrm, 1, 1000)
                             || '</Error>';

            return v_errorstring;
    end;

    begin
        select
            count(*)
        into v_linkreportnumb
        from
            gom_e2br3_c_1_10_r
        where
                master_id = p_master_id
            and revision = v_safetyreportversion;

        if v_linkreportnumb > 0 then
            select
                xmlagg(xmlforest(xmlforest(c_1_10_r as "linkreportnumb") as "linkedreport")).getclobval()
            into v_temp
            from
                gom_e2br3_c_1_10_r
            where
                    master_id = p_master_id
                and revision = v_safetyreportversion;

            v_final_r2 := v_final_r2 || v_temp;
        end if;

    exception
        when others then
            v_errorstring := '<Error>Issue in linked report information for the case : '
                             || p_master_id
                             || ' '
                             || substr(sqlerrm, 1, 1000)
                             || '</Error>';

            return v_errorstring;
    end;

    begin
        select
            count(*)
        into v_count
        from
            gom_attachment
        where
                master_id = p_master_id
            and revision = v_safetyreportversion
            and title is not null
            and comments = '1'; /* Lit. attachments*/
        if v_count > 0 then
            select
                substr(title, 1, 500)
            into v_literaturereference
            from
                gom_attachment
            where
                title is not null
                and rownum = 1
                and master_id = p_master_id
                and revision = v_safetyreportversion
                and comments = '1';

        end if;

        select
            xmlelement(
                "primarysource",
                '',
                xmlforest(decode(
                    nvl(c_2_r_1_1, 'MSK'),
                    'MSK',
                    null,
                    'ASKU',
                    null,
                    'NASK',
                    null,
                    'UNK',
                    null,
                    decode(p_privacy,
                           1,
                           'PRIVACY',
                           substr(c_2_r_1_1, 1, 10))
                ) as "reportertitle",
                decode(
                    nvl(c_2_r_1_2, 'MSK'),
                    'MSK',
                    null,
                    'ASKU',
                    null,
                    'NASK',
                    null,
                    'UNK',
                    null,
                    decode(p_privacy,
                           1,
                           'PRIVACY',
                           substr(c_2_r_1_2, 1, 35))
                ) as "reportergivename",
                decode(
                    nvl(c_2_r_1_3, 'MSK'),
                    'MSK',
                    null,
                    'ASKU',
                    null,
                    'NASK',
                    null,
                    'UNK',
                    null,
                    decode(p_privacy,
                           1,
                           'PRIVACY',
                           substr(c_2_r_1_3, 1, 15))
                ) as "reportermiddlename",
                decode(
                    nvl(c_2_r_1_4, 'MSK'),
                    'MSK',
                    null,
                    'ASKU',
                    null,
                    'NASK',
                    null,
                    'UNK',
                    null,
                    decode(p_privacy,
                           1,
                           'PRIVACY',
                           substr(c_2_r_1_4, 1, 35))
                ) as "reporterfamilyname",
                decode(
                    nvl(c_2_r_2_1, 'MSK'),
                    'MSK',
                    null,
                    'ASKU',
                    null,
                    'NASK',
                    null,
                    'UNK',
                    null,
                    decode(p_privacy,
                           1,
                           'PRIVACY',
                           substr(c_2_r_2_1, 1, 60))
                ) as "reporterorganization",
                decode(
                    nvl(c_2_r_2_2, 'MSK'),
                    'MSK',
                    null,
                    'ASKU',
                    null,
                    'NASK',
                    null,
                    'UNK',
                    null,
                    decode(p_privacy,
                           1,
                           'PRIVACY',
                           substr(c_2_r_2_2, 1, 60))
                ) as "reporterdepartment",
                decode(
                    nvl(c_2_r_2_3, 'MSK'),
                    'MSK',
                    null,
                    'ASKU',
                    null,
                    'NASK',
                    null,
                    'UNK',
                    null,
                    decode(p_privacy,
                           1,
                           'PRIVACY',
                           substr(c_2_r_2_3, 1, 60))
                ) as "reporterstreet",
                decode(
                    nvl(c_2_r_2_4, 'MSK'),
                    'MSK',
                    null,
                    'ASKU',
                    null,
                    'NASK',
                    null,
                    'UNK',
                    null,
                    decode(p_privacy,
                           1,
                           'PRIVACY',
                           substr(c_2_r_2_4, 1, 35))
                ) as "reportercity",
                decode(
                    nvl(c_2_r_2_5, 'MSK'),
                    'MSK',
                    null,
                    'ASKU',
                    null,
                    'NASK',
                    null,
                    'UNK',
                    null,
                    decode(p_privacy,
                           1,
                           'PRIVACY',
                           substr(c_2_r_2_5, 1, 40))
                ) as "reporterstate",
                decode(
                    nvl(c_2_r_2_6, 'MSK'),
                    'MSK',
                    null,
                    'ASKU',
                    null,
                    'NASK',
                    null,
                    'UNK',
                    null,
                    decode(p_privacy,
                           1,
                           'PRIVACY',
                           substr(c_2_r_2_6, 1, 15))
                ) as "reporterpostcode",
                replace(c_2_r_3, 'XI', 'GB') as "reportercountry",        
       -- substr(reporteremailaddress,1,100) AS "reporteremailaddress",     
                rep_qual.lv_numval2 as "qualification",
                v_literaturereference as "literaturereference",
                decode(
                    substr(c_5_2, 1, 100),
                    'ASKU',
                    null,
                    'NASK',
                    null,
                    substr(c_5_2, 1, 100)
                ) as "studyname",
                decode(
                    substr(c_5_3, 1, 35),
                    'ASKU',
                    null,
                    'NASK',
                    null,
                    substr(c_5_3, 1, 35)
                ) as "sponsorstudynumb",
                c_5_4 as "observestudytype")
            ).getclobval()
        into v_temp
        from
            gom_e2br3_c_2_r a
            left join gom_lv          rep_qual on lv_refid = 507
                                         and to_char(lv_numval1) = a.c_2_r_4 -- Qualification 
            join gom_e2br3_c     b on a.master_id = b.master_id
                                  and a.revision = b.revision
                                  and a.master_id = p_master_id
                                  and a.revision = v_safetyreportversion
                                  and c_2_r_5 = 1;

        v_final_r2 := v_final_r2 || v_temp;
    exception
        when others then
            v_errorstring := '<Error>Issue in reporter information for the case : '
                             || p_master_id
                             || ' '
                             || substr(sqlerrm, 1, 1000)
                             || '</Error>';

            return v_errorstring;
    end;

    begin
        select
            xmlelement(
                "sender",
                '',
                xmlforest(e2b_type as "sendertype",
                substr(e2b_organization, 1, 60) as "senderorganization",
                substr(e2b_department, 1, 60) as "senderdepartment",
                substr(e2b_title, 1, 10) as "sendertitle",
                substr(e2b_givenname, 1, 35) as "sendergivename",
                substr(e2b_middlename, 1, 15) as "sendermiddlename",
                substr(e2b_familyname, 1, 35) as "senderfamilyname",
                substr(e2b_streetaddress, 1, 40) as "senderstreetaddress",
                substr(e2b_city, 1, 35) as "sendercity",
                substr(e2b_state, 1, 40) as "senderstate",
                substr(e2b_postcode, 1, 15) as "senderpostcode",
                replace(e2b_countrycode, 'XI', 'GB') as "sendercountrycode",
                substr(e2b_tel, 1, 10) as "sendertel",
                substr(e2b_telextension, 1, 5) as "sendertelextension",
                e2b_telcountrycode as "sendertelcountrycode",
                substr(e2b_fax, 1, 10) as "senderfax",
                substr(e2b_faxextension, 1, 5) as "senderfaxextension",
                e2b_faxcountrycode as "senderfaxcountrycode",
                substr(e2b_emailaddress, 1, 100) as "senderemailaddress")
            ).getclobval()
        into v_temp
        from
            gom_orgentities
        where
                orgentities_id = p_sender_id
            and current_revision = 1;

        v_final_r2 := v_final_r2 || v_temp;
    exception
        when others then
            v_errorstring := '<Error>Issue in Sender information for the case : '
                             || p_master_id
                             || ' '
                             || substr(sqlerrm, 1, 1000)
                             || '</Error>';

            return v_errorstring;
    end;

    begin
        select
            xmlelement(
                "receiver",
                '',
                xmlforest(e2b_type as "receivertype",
                e2b_organization as "receiverorganization",
                e2b_department as "receiverdepartment",
                e2b_title as "receivertitle",
                e2b_givenname as "receivergivename",
                e2b_middlename as "receivermiddlename",
                e2b_familyname as "receiverfamilyname",
                e2b_streetaddress as "receiverstreetaddress",
                e2b_city as "receivercity",
                e2b_state as "receiverstate",
                e2b_postcode as "receiverpostcode",
                replace(e2b_countrycode, 'XI', 'GB') as "receivercountrycode",
                e2b_tel as "receivertel",
                e2b_telextension as "receivertelextension",
                e2b_telcountrycode as "receivertelcountrycode",
                e2b_fax as "receiverfax",
                e2b_faxextension as "receiverfaxextension",
                e2b_faxcountrycode as "receiverfaxcountrycode",
                e2b_emailaddress as "receiveremailaddress")
            ).getclobval()
        into v_temp
        from
            gom_orgentities
        where
                orgentities_id = p_rep_destination_id
            and current_revision = 1;

        v_final_r2 := v_final_r2 || v_temp;
    exception
        when others then
            v_errorstring := '<Error>Issue in receiver information for the case : '
                             || p_master_id
                             || ' '
                             || substr(sqlerrm, 1, 1000)
                             || '</Error>';

            return v_errorstring;
    end;

    begin
        v_final_r2 := v_final_r2 || '<patient>';
        select
            xmlforest(  
        -- decode(nvl(D_1,'MSK'),'MSK',null,'ASKU',null,'NASK',null,'UNK',null,decode(P_PRIVACY,1,'PRIVACY',substr(D_1,1,10))) AS "patientinitial",   
        /* Make sure we generate at least one value in patient - this field therefore defaults to unknown if no other scenarios apply */
            decode(
                nvl(d_1, 'UNKNOWN'),
                'MSK',
                'PRIVACY',
                'ASKU',
                'UNKNOWN',
                'NASK',
                'UNKNOWN',
                'UNKNOWN',
                'UNKNOWN',
                decode(p_privacy,
                       1,
                       'PRIVACY',
                       substr(d_1, 1, 10))
            ) as "patientinitial",   
        --nvl2(D_1,decode(p_privacy,1,'PRIVACY','MSK',null,'ASKU',null,'NASK',null,'UNK',null,substr(D_1,1,10)),null) AS "patientinitial",     
            decode(
                substr(d_1_1_1, 1, 20),
                'MSK',
                null,
                substr(d_1_1_1, 1, 20)
            ) as "patientgpmedicalrecordnumb",
            decode(
                substr(d_1_1_2, 1, 20),
                'MSK',
                null,
                substr(d_1_1_2, 1, 20)
            ) as "patientspecialistrecordnumb",
            decode(
                substr(d_1_1_3, 1, 20),
                'MSK',
                null,
                substr(d_1_1_3, 1, 20)
            ) as "patienthospitalrecordnumb",
            decode(
                substr(d_1_1_4, 1, 20),
                'MSK',
                null,
                substr(d_1_1_4, 1, 20)
            ) as "patientinvestigationnumb",
            nvl2(d_2_1,
                 decode(p_privacy,
                        1,
                        null,
                        (decode(
                length(d_2_1),
                8,
                102
            ))),
                 null) as "patientbirthdateformat",
            nvl2(d_2_1,
                 decode(p_privacy,
                        1,
                        null,
                        (decode(d_2_1, 'MSK', null, d_2_1))),
                 null) as "patientbirthdate",
            decode(d_2_2b,
                   'wk',
                   round(d_2_2a / 52),
                   'mo',
                   round(d_2_2a / 12),
                   'd',
                   round(d_2_2a / 365),
                   'a',
                   d_2_2a) as "patientonsetage",
            nvl2(d_2_2a, 801, null) as "patientonsetageunit",
            d_2_2_1a as "gestationperiod",
            nvl2(d_2_2_1a,
                 decode(d_2_2_1b, 'mo', 802, 'wk', 803,
                        'd', 804, '{Trimester}', 810),
                 null) as "gestationperiodunit",
            decode(d_2_3, '1', 1, '2', 2,
                   '3', 3, '4', 4, 5,
                   '5', 6, '6', null) as "patientagegroup",
            d_3 as "patientweight",
            d_4 as "patientheight",
            decode(d_5, 'MSK', 'PRIVACY', 'ASKU', 'UNKNOWN',
                   'NASK', 'UNKNOWN', d_5) as "patientsex",
            nvl2(d_6,
                 decode(p_privacy,
                        1,
                        null,
                        nvl2(d_6,
                             decode(
                length(d_6),
                8,
                102,
                6,
                610,
                4,
                602
            ),
                             null)),
                 null) as "lastmenstrualdateformat",
            nvl2(d_6,
                 decode(p_privacy, 1, null, d_6),
                 null) as "patientlastmenstrualdate",
            substr(d_7_2, 1, 10000) as "patientmedicalhistorytext",
            resultstestsprocedures as "resultstestsprocedures").getclobval()
        into v_temp
        from
            gom_e2br3_d
        where
                master_id = p_master_id
            and revision = v_safetyreportversion;

        v_final_r2 := v_final_r2 || v_temp;
    exception
        when others then
            v_errorstring := '<Error>Issue in patient information for the case : '
                             || p_master_id
                             || ' '
                             || substr(sqlerrm, 1, 1000)
                             || '</Error>';

            return v_errorstring;
    end;

    begin
        select
            count(*)
        into v_medicalhistoryepisode
        from
            gom_e2br3_d_7_1_r
        where
                master_id = p_master_id
            and revision = v_safetyreportversion;

        if v_medicalhistoryepisode > 0 then
            select
                xmlagg(xmlelement(
                    "medicalhistoryepisode",
                       '',
                       xmlforest(
                        case
                            when instr(d_7_1_r_1a, '.') = 0 then
                                d_7_1_r_1a || '.0'
                            else
                                d_7_1_r_1a
                        end
                    as "patientepisodenamemeddraversion",
                       d_7_1_r_1b as "patientepisodename",
                       nvl2(d_7_1_r_2,
                            decode(p_privacy,
                                   1,
                                   null,
                                   decode(
                        length(decode(d_7_1_r_2, 'MSK', null, 'ASKU', null,
                                      'NASK', null, 'UNK', null, d_7_1_r_2)),
                        8,
                        102,
                        6,
                        610,
                        4,
                        602,
                        null
                    )),
                            null) as "patientmedicalstartdateformat",
                       nvl2(d_7_1_r_2,
                            decode(p_privacy,
                                   1,
                                   null,
                                   decode(d_7_1_r_2, 'MSK', null, 'ASKU', null,
                                          'NASK', null, 'UNK', null, d_7_1_r_2)),
                            null) as "patientmedicalstartdate",
                       nvl2(d_7_1_r_3,
                            decode(p_privacy,
                                   1,
                                   null,
                                   decode(d_7_1_r_3, 'true', 1, 'false', 2,
                                          3)),
                            null) as "patientmedicalcontinue",
                       nvl2(d_7_1_r_4,
                            decode(p_privacy,
                                   1,
                                   null,
                                   decode(
                        length(decode(d_7_1_r_4, 'MSK', null, 'ASKU', null,
                                      'NASK', null, 'UNK', null, d_7_1_r_4)),
                        8,
                        102,
                        6,
                        610,
                        4,
                        602,
                        null
                    )),
                            null) as "patientmedicalenddateformat",
                       nvl2(d_7_1_r_4,
                            decode(p_privacy,
                                   1,
                                   null,
                                   decode(d_7_1_r_4, 'MSK', null, 'ASKU', null,
                                          'NASK', null, 'UNK', null, d_7_1_r_4)),
                            null) as "patientmedicalenddate",
                       substr(d_7_1_r_5, 1, 100) as "patientmedicalcomment")
                )).getclobval()
            into v_temp
            from
                gom_e2br3_d_7_1_r
            where
                    master_id = p_master_id
                and revision = v_safetyreportversion;

            v_final_r2 := v_final_r2 || v_temp;
        end if;

    exception
        when others then
            v_errorstring := '<Error>Issue in patient medicalhistoryepisode information for the case : '
                             || p_master_id
                             || ' '
                             || substr(sqlerrm, 1, 1000)
                             || '</Error>';

            return v_errorstring;
    end;

    begin
        select
            count(*)
        into v_patientpastdrugtherapy
        from
            gom_e2br3_d
        where
                master_id = p_master_id
            and revision = v_safetyreportversion;

        if v_patientpastdrugtherapy > 0 then
            select
                xmlagg(xmlelement(
                    "patientpastdrugtherapy",
                       '',
                       xmlforest(substr(d_8_r_1, 1, 70) as "patientdrugname",
                       nvl2(d_8_r_4,
                            decode(p_privacy,
                                   1,
                                   null,
                                   decode(
                        length(decode(d_8_r_4, 'MSK', null, 'ASKU', null,
                                      'NASK', null, d_8_r_4)),
                        8,
                        102,
                        6,
                        610,
                        4,
                        602,
                        null
                    )),
                            null) as "patientdrugstartdateformat",
                       nvl2(d_8_r_4,
                            decode(p_privacy,
                                   1,
                                   null,
                                   decode(d_8_r_4, 'MSK', null, 'ASKU', null,
                                          'NASK', null, 'UNK', null, d_8_r_4)),
                            null) as "patientdrugstartdate",
                       nvl2(d_8_r_5,
                            decode(p_privacy,
                                   1,
                                   null,
                                   decode(
                        length(decode(d_8_r_5, 'MSK', null, 'ASKU', null,
                                      'NASK', null, d_8_r_5)),
                        8,
                        102,
                        6,
                        610,
                        4,
                        602,
                        null
                    )),
                            null) as "patientdrugenddateformat",
                       nvl2(d_8_r_5,
                            decode(p_privacy,
                                   1,
                                   null,
                                   decode(d_8_r_5, 'MSK', null, 'ASKU', null,
                                          'NASK', null, 'UNK', null, d_8_r_5)),
                            null) as "patientdrugenddate",
                       case
                           when instr(d_8_r_6a, '.') = 0 then
                                d_8_r_6a || '.0'
                           else
                               d_8_r_6a
                       end
                    as "patientindicationmeddraversion",
                       d_8_r_6b as "patientdrugindication",
                       case
                           when instr(d_8_r_7a, '.') = 0 then
                                d_8_r_7a || '.0'
                           else
                               d_8_r_7a
                       end
                    as "patientdrgreactionmeddraversion",
                       d_8_r_7b as "patientdrugreaction")
                )).getclobval()
            into v_temp
            from
                gom_e2br3_d_8_r
            where
                    master_id = p_master_id
                and revision = v_safetyreportversion;

            v_final_r2 := v_final_r2 || v_temp;
        end if;

    exception
        when others then
            v_errorstring := '<Error>Issue in patient patientpastdrugtherapy information for the case : '
                             || p_master_id
                             || ' '
                             || substr(sqlerrm, 1, 1000)
                             || '</Error>';

            return v_errorstring;
    end;

    begin
        v_final_r2 := v_final_r2 || '<patientdeath>';
        select
            xmlforest(decode(
                length(decode(d_9_1, 'MSK', 'NF', 'ASKU', 'NF',
                              'NASK', 'NF', d_9_1)),
                8,
                102,
                6,
                610,
                4,
                602,
                null
            ) as "patientdeathdateformat",
            decode(d_9_1, 'MSK', null, 'ASKU', null,
                   'NASK', null, 'UNK', null, d_9_1) as "patientdeathdate",
            decode(d_9_3, 'true', 1, 'false', 2,
                   null, null, 3) as "patientautopsyyesno").getclobval()
        into v_temp
        from
            gom_e2br3_d
        where
                master_id = p_master_id
            and revision = v_safetyreportversion;

        v_final_r2 := v_final_r2 || v_temp;
        select
            count(*)
        into v_patientdeathcause
        from
            gom_e2br3_d_9_2_r
        where
                master_id = p_master_id
            and revision = v_safetyreportversion;

        if v_patientdeathcause > 0 then
            select
                xmlagg(xmlelement(
                    "patientdeathcause",
                       '',
                       xmlforest(
                        case
                            when instr(d_9_2_r_1a, '.') = 0 then
                                d_9_2_r_1a || '.0'
                            else
                                d_9_2_r_1a
                        end
                    as "patientdeathreportmeddraversion",
                       substr(d_9_2_r_1b, 1, 100) as "patientdeathreport")
                )).getclobval()
            into v_temp
            from
                gom_e2br3_d_9_2_r
            where
                    master_id = p_master_id
                and revision = v_safetyreportversion;

            v_final_r2 := v_final_r2 || v_temp;
        end if;

        select
            count(*)
        into v_patientautopsy
        from
            gom_e2br3_d_9_4_r
        where
                master_id = p_master_id
            and revision = v_safetyreportversion;

        if v_patientautopsy > 0 then
            select
                xmlagg(xmlelement(
                    "patientautopsy",
                       '',
                       xmlforest(
                        case
                            when instr(d_9_4_r_1a, '.') = 0 then
                                d_9_4_r_1a || '.0'
                            else
                                d_9_4_r_1a
                        end
                    as "patientdetermautopsmeddraversion",
                       d_9_4_r_1b as "patientdetermineautopsy")
                )).getclobval()
            into v_temp
            from
                gom_e2br3_d_9_4_r
            where
                    master_id = p_master_id
                and revision = v_safetyreportversion;

            v_final_r2 := v_final_r2 || v_temp;
        end if;

        v_final_r2 := v_final_r2 || '</patientdeath>';
    exception
        when others then
            v_errorstring := '<Error>Issue in patientdeath information for the case : '
                             || p_master_id
                             || ' '
                             || substr(sqlerrm, 1, 1000)
                             || '</Error>';

            return v_errorstring;
    end;

    begin
        v_final_r2 := v_final_r2 || '<parent>';
        select
            xmlforest(decode(
                nvl(d_10_1, 'MSK'),
                'MSK',
                null,
                'ASKU',
                null,
                'NASK',
                null,
                'UNK',
                null,
                decode(p_privacy,
                       1,
                       'PRIVACY',
                       substr(d_10_1, 1, 10))
            ) as "parentidentification",
            nvl2(d_10_2_1,
                 decode(p_privacy,
                        1,
                        null,
                        decode(
                length(d_10_2_1),
                8,
                102,
                null
            )),
                 null) as "parentbirthdateformat",
            nvl2(d_10_2_1,
                 decode(p_privacy,
                        1,
                        null,
                        decode(d_10_2_1, 'MSK', null, 'ASKU', null,
                               'NASK', null, 'UNK', null, d_10_2_1)),
                 null) as "parentbirthdate",
            substr(d_10_2_2a, 1, 2) as "parentage",
            decode(d_10_2_2b, 'a', 801, 'mo', 802,
                   'wk', 803, 'd', 804, 'h',
                   805, 'min', 806) as "parentageunit",
            decode(
                length(d_10_3),
                8,
                102,
                null
            ) as "parentlastmenstrualdateformat",
            decode(d_10_3, 'MSK', null, 'ASKU', null,
                   'NASK', null, 'UNK', null, d_10_3) as "parentlastmenstrualdate",
            d_10_4 as "parentweight",
            d_10_5 as "parentheight",
            decode(d_10_6, 1, 1, 2, 2,
                   9, 9, 0, 0, null) as "parentsex",
            substr(d_10_7_2, 1, 10000) as "parentmedicalrelevanttext").getclobval()
        into v_temp
        from
            gom_e2br3_d
        where
                master_id = p_master_id
            and revision = v_safetyreportversion;

        v_final_r2 := v_final_r2 || v_temp;
        select
            count(*)
        into v_parentmedicalhistoryepisode
        from
            gom_e2br3_d_10_7_1_r
        where
                master_id = p_master_id
            and revision = v_safetyreportversion;

        if v_parentmedicalhistoryepisode > 0 then
            select
                xmlagg(xmlelement(
                    "parentmedicalhistoryepisode",
                       '',
                       xmlforest(
                        case
                            when instr(d_10_7_1_r_1a, '.') = 0 then
                                d_10_7_1_r_1a || '.0'
                            else
                                d_10_7_1_r_1a
                        end
                    as "parentmdepisodemeddraversion",
                       d_10_7_1_r_1b as "parentmedicalepisodename",
                       decode(
                        length(decode(d_10_7_1_r_2, 'MSK', null, 'ASKU', null,
                                      'NASK', null, 'UNK', null, d_10_7_1_r_2)),
                        8,
                        102,
                        6,
                        610,
                        4,
                        602,
                        null
                    ) as "parentmedicalstartdateformat",
                       decode(d_10_7_1_r_2, 'MSK', null, 'ASKU', null,
                              'NASK', null, 'UNK', null, d_10_7_1_r_2) as "parentmedicalstartdate",
                       decode(d_10_7_1_r_3, 'true', 1, 'false', 2,
                              null) as "parentmedicalcontinue",
                       decode(
                        length(decode(d_10_7_1_r_4, 'MSK', null, 'ASKU', null,
                                      'NASK', null, 'UNK', null, d_10_7_1_r_4)),
                        8,
                        102,
                        6,
                        610,
                        4,
                        602,
                        null
                    ) as "parentmedicalenddateformat",
                       decode(d_10_7_1_r_4, 'MSK', null, 'ASKU', null,
                              'NASK', null, 'UNK', null, d_10_7_1_r_4) as "parentmedicalenddate",
                       substr(d_10_7_1_r_5, 1, 100) as "parentmedicalcomment")
                )).getclobval()
            into v_temp
            from
                gom_e2br3_d_10_7_1_r
            where
                    master_id = p_master_id
                and revision = v_safetyreportversion;

            v_final_r2 := v_final_r2 || v_temp;
        end if;   
 
 
 
 
        -------------------------------------------parentpastdrugtherapy section      
        begin
            select
                count(*)
            into v_parentpastdrugtherapy
            from
                gom_e2br3_d_10_8_r
            where
                    master_id = p_master_id
                and revision = v_safetyreportversion;

            if v_patientpastdrugtherapy > 0 then
                select
                    xmlagg(xmlelement(
                        "parentpastdrugtherapy",
                           '',
                           xmlforest(d_10_8_r_1 as "parentdrugname",
                           decode(
                            length(decode(d_10_8_r_4, 'MSK', null, 'ASKU', null,
                                          'NASK', null, d_10_8_r_4)),
                            8,
                            102,
                            6,
                            610,
                            4,
                            602,
                            null
                        ) as "parentdrugstartdateformat",
                           decode(d_10_8_r_4, 'MSK', null, 'ASKU', null,
                                  'NASK', null, 'UNK', null, d_10_8_r_4) as "parentdrugstartdate",
                           decode(
                            length(decode(d_10_8_r_5, 'MSK', null, 'ASKU', null,
                                          'NASK', null, d_10_8_r_5)),
                            8,
                            102,
                            6,
                            610,
                            4,
                            602,
                            null
                        ) as "parentdrugenddateformat",
                           decode(d_10_8_r_5, 'MSK', null, 'ASKU', null,
                                  'NASK', null, 'UNK', null, d_10_8_r_5) as "parentdrugenddate",
                           case
                               when instr(d_10_8_r_6a, '.') = 0 then
                                    d_10_8_r_6a || '.0'
                               else
                                   d_10_8_r_6a
                           end
                        as "parentdrgindicationmeddraversion",
                           d_10_8_r_6b as "parentdrugindication",
                           case
                               when instr(d_10_8_r_7a, '.') = 0 then
                                    d_10_8_r_7a || '.0'
                               else
                                   d_10_8_r_7a
                           end
                        as "parentdrgreactionmeddraversion",
                           d_10_8_r_7b as "parentdrugreaction")
                    )).getclobval()
                into v_temp
                from
                    gom_e2br3_d_10_8_r
                where
                        master_id = p_master_id
                    and revision = v_safetyreportversion;

                v_final_r2 := v_final_r2 || v_temp;
            end if;

        exception
            when others then
                v_errorstring := '<Error>Issue in parentpastdrugtherapy information for the case : '
                                 || p_master_id
                                 || ' '
                                 || substr(sqlerrm, 1, 1000)
                                 || '</Error>';

                return v_errorstring;
        end;    
 
--------------------------------------------------------------------------------      

        v_final_r2 := v_final_r2 || '</parent>';
    exception
        when others then
            v_errorstring := '<Error>Issue in Parent information for the case : '
                             || p_master_id
                             || ' '
                             || substr(sqlerrm, 1, 1000)
                             || '</Error>';

            return v_errorstring;
    end;

    begin
        for i in (
            select distinct
                e.e_i_1_2            as e_i_1_2,
                e.e_i_2_1a           as e_i_2_1a,
                e.e_i_2_1b           as e_i_2_1b,
                e.e_i_3_1            as e_i_3_1,
                e.e_i_4              as e_i_4,
                e.e_i_5              as e_i_5,
                e.e_i_6a             as e_i_6a,
                e.e_i_6b             as e_i_6b,
                g_k_9_i.g_k_9_i_3_1a as g_k_9_i_3_1a,
                g_k_9_i.g_k_9_i_3_1b as g_k_9_i_3_1b,
                g_k_9_i.g_k_9_i_3_2a as g_k_9_i_3_2a,
                g_k_9_i.g_k_9_i_3_2b as g_k_9_i_3_2b,
                e.e_i_7              as e_i_7
            from
                gom_e2br3_g_k_9_i g_k_9_i,
                gom_e2br3_e       e
            where
                    e.id = g_k_9_i.event_id
                and e.master_id = g_k_9_i.master_id
                and e.master_id = p_master_id
                and e.revision = v_safetyreportversion
        ) loop
            begin
                select
                    pt_code
                into v_reactionmeddrapt
                from
                    meddra_low_level_term
                where
                        llt_code = i.e_i_2_1b
                    and meddra_version = i.e_i_2_1a
                    and language_code = 'EN';

            exception
                when others then
                    v_errorstring := '<Error>Issue in MedDRA information for the case : '
                                     || p_master_id
                                     || ' Check MedDRA browser is available and E_I_2_1B(LLT) is added in Event table'
                                     || substr(sqlerrm, 1, 1000)
                                     || '</Error>';

                    return v_errorstring;
            end;

            select
                xmlagg(xmlelement(
                    "reaction",
                       '',
                       xmlforest(i.e_i_1_2 as "primarysourcereaction",
                       case
                           when instr(i.e_i_2_1a, '.') = 0 then
                                i.e_i_2_1a || '.0'
                           else
                               i.e_i_2_1a
                       end
                    as "reactionmeddraversionllt",
                       i.e_i_2_1b as "reactionmeddrallt",
                       case
                           when instr(i.e_i_2_1a, '.') = 0 then
                                i.e_i_2_1a || '.0'
                           else
                               i.e_i_2_1a
                       end
                    as "reactionmeddraversionpt", -- Need to be revisited after MedDRA lodaing   
                       v_reactionmeddrapt as "reactionmeddrapt",
                       i.e_i_3_1 as "termhighlighted",
                       case gom_e2b_r3_is_null_flavor(i.e_i_4)
                            when 1 then
                                null
                            else
                                decode(
                                    length(i.e_i_4),
                                    8,
                                    102,
                                    6,
                                    610,
                                    4,
                                    602,
                                    12,
                                    203,
                                    null
                                )
                       end
                    as "reactionstartdateformat",
                       decode(i.e_i_4, 'MSK', null, 'ASKU', null,
                              'NASK', null, 'UNK', null, i.e_i_4) as "reactionstartdate",
                       case gom_e2b_r3_is_null_flavor(i.e_i_5)
                            when 1 then
                                null
                            else
                                decode(
                                    length(i.e_i_5),
                                    8,
                                    102,
                                    6,
                                    610,
                                    4,
                                    602,
                                    12,
                                    203,
                                    null
                                )
                       end
                    as "reactionenddateformat",
                       decode(i.e_i_5, 'MSK', null, 'ASKU', null,
                              'NASK', null, 'UNK', null, i.e_i_5) as "reactionenddate",
                       i.e_i_6a as "reactionduration",
                       decode(i.e_i_6b, 'a', 801, 'mo', 802,
                              'wk', 803, 'd', 804, 'h',
                              805, 'min', 806, 's', 807) as "reactiondurationunit",
                       i.g_k_9_i_3_1a as "reactionfirsttime",
                       decode(i.g_k_9_i_3_1b, 'a', 801, 'mo', 802,
                              'wk', 803, 'd', 804, 'h',
                              805, 'min', 806, 's', 807) as "reactionfirsttimeunit",
                       substr(i.g_k_9_i_3_2a, 1, 5) as "reactionlasttime",
                       decode(i.g_k_9_i_3_2b, 'a', 801, 'mo', 802,
                              'wk', 803, 'd', 804, 'h',
                              805, 'min', 806, 's', 807) as "reactionlasttimeunit",
                       decode(i.e_i_7, 1, 1, 2, 2,
                              3, 3, 4, 4, 5,
                              5, 0, 6, null) as "reactionoutcome")
                )).getclobval()
            into v_temp
            from
                dual;

            v_final_r2 := v_final_r2 || v_temp;
        end loop;
    exception
        when others then
            v_errorstring := '<Error>Issue in Events information for the case : '
                             || p_master_id
                             || ' '
                             || substr(sqlerrm, 1, 1000)
                             || '</Error>';

            return v_errorstring;
    end;

    begin
        select
            count(*)
        into v_lab
        from
            gom_e2br3_f_r
        where
                master_id = p_master_id
            and revision = v_safetyreportversion;

        if v_lab > 0 then
            select
                xmlagg(xmlelement(
                    "test",
                       xmlforest(decode(
                        length(decode(f.f_r_1, 'UNK', null, 'MSK', null,
                                      'ASKU', null, 'NASK', null, f.f_r_1)),
                        8,
                        102,
                        6,
                        610,
                        4,
                        602,
                        null
                    ) as "testdateformat",
                       decode(f.f_r_1, 'UNK', null, 'MSK', null,
                              'ASKU', null, 'NASK', null, f.f_r_1) as "testdate",   
                              --(select LLT_NAME from MEDDRA_LOW_LEVEL_TERM where LLT_CODE=F.F_R_2_2B) AS "testname",   
                       f.f_r_2_2b as "testname",
                       nvl(f.f_r_3_2, f.f_r_3_4) as "testresult",   -- Populate the free text value if numeric value is blank HLP-14263
                       (
                        select
                            lv_charval4
                        from
                            gom_lv
                        where
                                lv_refid = 513
                            and lv_charval2 = f.f_r_3_3
                    ) as "testunit", -- write UCUM CODE LOGIC  
                       substr(f.f_r_4, 1, 10) as "lowtestrange",
                       substr(f.f_r_5, 1, 10) as "hightestrange",
                       decode(f.f_r_7, 'true', 1, 'false', 2,
                              null) as "moreinformation")
                )).getclobval()
            into v_temp
            from
                gom_e2br3_f_r f
            where
                    f.master_id = p_master_id
                and f.revision = v_safetyreportversion;

            v_final_r2 := v_final_r2 || v_temp;
        end if;

    exception
        when others then
            v_errorstring := '<Error>Issue in Lab information for the case : '
                             || p_master_id
                             || ' '
                             || substr(sqlerrm, 1, 1000)
                             || '</Error>';

            return v_errorstring;
    end;    
--------------------------------------------------------------------------------         
    begin
        select
            gom_case_blinding_status(p_master_id, v_safetyreportversion)
        into l_caseblindingstatus
        from
            dual;

        for i in (
            select
                gk.master_id   as master_id,
                gk.id          as v_gk_id,
                gk4.id         as p_gk4_id,
                gk4.product_id as p_gk4_product_id,
                gk7.id         as p_gk7_id,
                gk7.product_id as p_gk7_product_id,    
                            --  E.ID AS P_E_ID,    
                gk9.product_id as p_gk9_product_id,    
                            --  GK9.EVENT_ID P_GK9_EVENT_ID, 
                gk.g_k_1, 
                              -- Product name  
                case
                    when gk.id = p_primaryproductid
                         and p_primaryproducttradename is not null then
                        p_primaryproducttradename -- Local tradename
                    else
                        gk.g_k_2_2 -- Original g.k.2.2 from ICSR record
                end            g_k_2_2,
                gk.g_k_2_4,
                gk4.g_k_4_r_7,
                case
                    when gk.id = p_primaryproductid
                         and p_primaryproductauthno is not null then
                        p_primaryproductauthno -- Local auth no
                end            g_k_3_1,
                gk.g_k_3_2,
                gk.g_k_3_3,
                gk4.g_k_4_r_1a,
                gk4.g_k_4_r_1b,
                frequency_b_4_k_5_3,
                gk4.g_k_4_r_2,
                gk4.g_k_4_r_3,
                gk.g_k_5a,
                gk.g_k_5b,
                gk4.g_k_4_r_8,
                gk4.g_k_4_r_9_1,
                gk4.g_k_4_r_10_1_codelist,
                gk4.g_k_4_r_11_1_codelist,
                gk.g_k_6a,
                gk.g_k_6b,
                gk7.g_k_7_r_2a,
                gk7.g_k_7_r_2b,
                gk4.g_k_4_r_4,
                gk9.g_k_9_i_3_1a,
                gk9.g_k_9_i_3_1b,
                gk9.g_k_9_i_3_2a,
                gk9.g_k_9_i_3_2b,
                gk4.g_k_4_r_5,
                gk4.g_k_4_r_6a,
                gk4.g_k_4_r_6b,
                gk.g_k_8,
                gk9.g_k_9_i_4,
                gk.g_k_11
            from
                gom_e2br3_g_k     gk
                left outer join gom_e2br3_g_k_4_r gk4 on ( gk.master_id = gk4.master_id
                                                           and gk.id = gk4.product_id
                                                           and gk4.revision = gk.revision )
                left outer join gom_e2br3_g_k_7_r gk7 on ( gk.master_id = gk7.master_id
                                                           and gk.id = gk7.product_id
                                                           and gk7.revision = gk.revision ) 
                           --   left outer join GOM_E2BR3_E e on (gk.master_id=e.master_id and e.revision=gk.revision) 
                            --  left outer join    (select   distinct MASTER_ID, Revision, G_K_9_I_3_1A, event_id, G_K_9_I_3_1B,  G_K_9_I_3_2A, G_K_9_I_3_2B ,G_K_9_I_4,PRODUCT_ID                                          
                            --                       from GOM_E2BR3_G_K_9_I) GK9 ON  (gk.master_id=gk9.master_id and gk.id=gk9.product_id and e.id=gk9.event_id and gk9.revision=gk.revision) 
                left outer join (
                    select distinct
                        master_id,
                        revision,
                        g_k_9_i_3_1a,
                        g_k_9_i_3_1b,
                        g_k_9_i_3_2a,
                        g_k_9_i_3_2b,
                        g_k_9_i_4,
                        product_id
                    from
                        gom_e2br3_g_k_9_i
                )                 gk9 on ( gk.master_id = gk9.master_id
                           and gk.id = gk9.product_id
                           and gk9.revision = gk.revision )
            where
                    gk.master_id = p_master_id
                and gk.revision = v_safetyreportversion
                and gk.g_k_1 is not null /* Only include products with a valid drug code - i.e. suspect or concomittant */ 
                -- Blinding logic 
                and ( l_caseblindingstatus = 'UNBLINDED'
                      and p_blinding = 1
                      and gk.g_k_2_5 != 'false' /* Do not show unblinded product records */
                      or l_caseblindingstatus = 'UNBLINDED'
                      and p_blinding = 0
                      and gk.g_k_2_5 != 'true' /* Do not show blinded product records (i.e. IMP_BLINDED) */
                      or l_caseblindingstatus in ( 'BLINDED', 'N/A' ) )
        ) /* Show all Ã¢â‚¬â€œ there are either no unblinded records or case blinding is N/A Ã¢â‚¬â€œ in both cases we can show the products in the case without filtering */
        loop
            v_final_r2 := v_final_r2 || '<drug>';
            select
                xmlagg(xmlforest(i.g_k_1 as "drugcharacterization",
                       i.g_k_2_2 as "medicinalproduct",
                       replace(i.g_k_2_4, 'XI', 'GB') as "obtaindrugcountry",
                       i.g_k_4_r_7 as "drugbatchnumb",
                       i.g_k_3_1 as "drugauthorizationnumb",
                       replace(i.g_k_3_2, 'XI', 'GB') as "drugauthorizationcountry",
                       i.g_k_3_3 as "drugauthorizationholder",
                       i.g_k_4_r_1a as "drugstructuredosagenumb",
                       (
                    select
                        lv_charval4
                    from
                        gom_lv
                    where
                            lv_refid = 513
                        and lv_charval2 = i.g_k_4_r_1b
                ) as "drugstructuredosageunit",-- write UCUM CODE LOGIC  
                       i.frequency_b_4_k_5_3 as "drugseparatedosagenumb",
                       i.g_k_4_r_2 as "drugintervaldosageunitnumb",
                       decode(i.g_k_4_r_3, 'a', 801, 'mo', 802,
                              'wk', 803, 'd', 804, 'h',
                              805, 'min', 806) as "drugintervaldosagedefinition",
                       i.g_k_5a as "drugcumulativedosagenumb",
                       (
                    select
                        lv_charval4
                    from
                        gom_lv
                    where
                            lv_refid = 513
                        and lv_charval2 = i.g_k_5b
                ) as "drugcumulativedosageunit",
                       substr(i.g_k_4_r_8, 0, 100) as "drugdosagetext",
                       substr(i.g_k_4_r_9_1, 0, 50) as "drugdosageform",
                       (
                    select
                        substr('00' || sender_local_code, -3)
                    from
                        vw_st_admin_route
                    where
                            source_name_slc = 'ICH'
                        and parent_st_admin_route_id = i.g_k_4_r_10_1_codelist
                        and rownum = 1
                ) as "drugadministrationroute",   /* To be updated */
                       (
                    select
                        substr('00' || sender_local_code, -3)
                    from
                        vw_st_admin_route
                    where
                            source_name_slc = 'ICH'
                        and parent_st_admin_route_id = i.g_k_4_r_11_1_codelist
                        and rownum = 1
                ) as "drugparadministration",     /* To be updated */
                       i.g_k_6a as "reactiongestationperiod",
                       decode(i.g_k_6b, 'mo', 802, 'wk', 803,
                              'd', 804, '{trimester}', 810) as "reactiongestationperiodunit",
                       case
                           when instr(i.g_k_7_r_2a, '.') = 0 then
                               i.g_k_7_r_2a || '.0'
                           else
                               i.g_k_7_r_2a
                       end
                as "drugindicationmeddraversion",
                       i.g_k_7_r_2b as "drugindication",
                       decode(
                    length(decode(i.g_k_4_r_4, 'MSK', null, 'ASKU', null,
                                  'NASK', null, 'UNK', null, i.g_k_4_r_4)),
                    8,
                    102,
                    6,
                    610,
                    4,
                    602,
                    null
                ) as "drugstartdateformat",
                       decode(i.g_k_4_r_4, 'MSK', null, 'ASKU', null,
                              'NASK', null, i.g_k_4_r_4) as "drugstartdate",
                       i.g_k_9_i_3_1a as "drugstartperiod",
                       decode(i.g_k_9_i_3_1b, 'a', 801, 'mo', 802,
                              'wk', 803, 'd', 804, 'h',
                              805, 'min', 806, 's', 807) as "drugstartperiodunit",
                       i.g_k_9_i_3_2a as "druglastperiod",
                       decode(i.g_k_9_i_3_2b, 'a', 801, 'mo', 802,
                              'wk', 803, 'd', 804, 'h',
                              805, 'min', 806, 's', 807) as "druglastperiodunit",
                       decode(
                    length(decode(i.g_k_4_r_5, 'MSK', null, 'ASKU', null,
                                  'NASK', null, 'UNK', null, i.g_k_4_r_5)),
                    8,
                    102,
                    6,
                    610,
                    4,
                    602,
                    null
                ) as "drugenddateformat",
                       decode(i.g_k_4_r_5, 'MSK', null, 'ASKU', null,
                              'NASK', null, i.g_k_4_r_5) as "drugenddate",
                       nvl2(i.g_k_4_r_6b, i.g_k_4_r_6a, null) as "drugtreatmentduration",
                       decode(i.g_k_4_r_6b, 'a', 801, 'mo', 802,
                              'wk', 803, 'd', 804, 'h',
                              805, 'min', 806) as "drugtreatmentdurationunit",
                       decode(i.g_k_8, 1, 1, 2, 2,
                              3, 3, 4, 4, 0,
                              5, 9, 6) as "actiondrug",
                       decode(i.g_k_9_i_4, 1, 1, 2, 2,
                              3, 3) as "drugrecurreadministration",
                       substr(i.g_k_11, 1, 100) as "drugadditional")).getclobval()
            into v_drug_temp
            from
                dual;

            v_final_r2 := v_final_r2 || v_drug_temp;
            select
                xmlagg(xmlelement(
                    "activesubstance",
                       '',
                       xmlforest(gk23.g_k_2_3_r_1 as "activesubstancename")
                )).getclobval()
            into v_drug_temp
            from
                gom_e2br3_g_k_2_3_r gk23,
                gom_e2br3_g_k       gk
            where
                    gk23.master_id = gk.master_id
                and gk23.revision = gk.revision
                and gk23.product_id = gk.id
                and gk.revision = v_safetyreportversion
                and gk.master_id = i.master_id
                and gk.id = i.v_gk_id;

            v_final_r2 := v_final_r2 || v_drug_temp;
            select
                xmlagg(xmlelement(
                    "drugrecurrence",
                       '',
                       xmlforest(
                        case
                            when instr(e_i_2_1a, '.') = 0 then
                                e_i_2_1a || '.0'
                            else
                                e_i_2_1a
                        end
                    as "drugrecuractionmeddraversion",
                       e_i_2_1b as "drugrecuraction")
                )).getclobval()
            into v_temp
            from
                     gom_e2br3_e e
                join (
                    select distinct
                        master_id,
                        event_id,
                        g_k_9_i_4
                    from
                        gom_e2br3_g_k_9_i
                ) gk9 on ( e.master_id = gk9.master_id
                           and e.id = gk9.event_id )
            where
                    gk9.g_k_9_i_4 = 1
                and e.master_id = p_master_id
                and e.revision = v_safetyreportversion;

            v_final_r2 := v_final_r2 || v_temp;
            select
                xmlagg(xmlelement(
                    "drugreactionrelatedness",
                       xmlforest(
                        case
                            when instr(e.e_i_2_1a, '.') = 0 then
                                e.e_i_2_1a || '.0'
                            else
                                e.e_i_2_1a
                        end
                    as "drugreactionassesmeddraversion",
                       e.e_i_2_1b as "drugreactionasses",
                       gk9i.g_k_9_i_2_r_1 as "drugassessmentsource",
                       substr(gk9i.g_k_9_i_2_r_2, 1, 35) as "drugassessmentmethod",
                       substr(gk9i.g_k_9_i_2_r_3, 1, 35) as "drugresult")
                )).getclobval()
            into v_drug_temp
            from
                     gom_e2br3_g_k_9_i gk9i
                join gom_e2br3_g_k gk on ( gk9i.master_id = gk.master_id
                                           and gk9i.revision = gk.revision
                                           and gk.id = gk9i.product_id )
                join gom_e2br3_e   e on ( gk9i.master_id = e.master_id
                                        and gk9i.revision = e.revision
                                        and e.id = gk9i.event_id )
            where
                    gk.master_id = i.master_id
                and gk.revision = v_safetyreportversion
                and gk.id = i.v_gk_id
                and gk.g_k_1 = 1;

            v_final_r2 := v_final_r2 || v_drug_temp;
            v_final_r2 := v_final_r2 || '</drug>';
        end loop;

    exception
        when others then
            v_errorstring := '<Error>Issue in Drug information for the case : '
                             || p_master_id
                             || ' '
                             || substr(sqlerrm, 1, 1000)
                             || '</Error>';

            return v_errorstring;
    end;     
--------------------------------------------------------------------------------         

    begin
        select
            xmlagg(xmlelement(
                "summary",
                   xmlforest(gom_convert_for_iso88591(substr(h.h_1, 1, 19999)) as "narrativeincludeclinical",
                   gom_convert_for_iso88591(substr(h.h_2, 1, 500)) as "reportercomment",
                   case
                       when instr(h3r.h_3_r_1a, '.') = 0 then
                            h3r.h_3_r_1a || '.0'
                       else
                           h3r.h_3_r_1a
                   end
                as "senderdiagnosismeddraversion",
                   h3r.h_3_r_1b as "senderdiagnosis",
                   gom_convert_for_iso88591(substr(h.h_4, 1, 1999)) as "sendercomment")
            )).getclobval()
        into v_summary_temp
        from
            gom_e2br3_h     h
            left outer join gom_e2br3_h_3_r h3r on h3r.master_id = h.master_id
                                                   and h3r.revision = h.revision
        where
                h.master_id = p_master_id
            and h.revision = v_safetyreportversion
            and rownum = 1;

        v_final_r2 := v_final_r2 || v_summary_temp;
    exception
        when others then
            v_errorstring := '<Error>Issue in Narrative information for the case : '
                             || p_master_id
                             || ' '
                             || substr(sqlerrm, 1, 1000)
                             || '</Error>';

            return v_errorstring;
    end;

    v_final_r2 := v_final_r2 || '</patient>';
    v_final_r2 := v_final_r2 || '</safetyreport>';
    v_final_r2 := v_final_r2 || '</ichicsr>';
    v_final_r2 := replace(v_final_r2, '''', '');  
 
        -- Fix to ensure that ' is NOT escaped (it should only be escaped in attributes and that is not in scope for R2 files) 
    select
        replace(v_final_r2, '&apos;', '''')
    into v_final_r2
    from
        dual; 
 
 
        -- Add header 
    v_final_r2 := '<?xml version="1.0" encoding="'
                  || v_encoding
                  || '" standalone="no" ?><!DOCTYPE ichicsr SYSTEM "'
                  || v_dtd
                  || '">'
                  || v_final_r2;

    return v_final_r2;
exception
    when others then
        v_errorstring := '<Error>Error while generating R2 XML for the case : '
                         || p_master_id
                         || ' '
                         || substr(sqlerrm, 1, 1000)
                         || '</Error>';

        return v_errorstring;
end;
/

