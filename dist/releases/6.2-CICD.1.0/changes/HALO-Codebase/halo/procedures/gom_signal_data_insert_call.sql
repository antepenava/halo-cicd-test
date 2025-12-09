-- liquibase formatted sql
-- changeset HALO:1764246523869 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_signal_data_insert_call.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_signal_data_insert_call.sql:null:9f0cc1ee673052455302c823d444c3f83e3e86e4:create

create or replace procedure halo.gom_signal_data_insert_call (
    p_presigned_url in clob,
    p_master_id     number,
    p_version       number,
    l_source        varchar2--------------------------------------------------------------------------------------------------------------------

                                 -- Purpose:            Adds signal data from external sources to HALO

                                 -- Input/Output:       p_presigned_url: URL of the signal data, p_master_id: Signal run record, p_revision: Revision of p_master_id

                                 --

                                 -- Author:             Neha Dongre

                                 -- Changes:            2023-12-04 PSP: Minor updates to the column numbering. Added Product API (ingredient)

                                 --                     2024-01-02 PSP: Updated to use meddra_full and only search for primary soc path when adding meddra

                                 --                     2024-01-02 PSP: 14-01-2024 Turned off extensive INFO only logging.
                                 --                     2024-04-10 PSP: Updated case statement to have an else-section.

                                 --------------------------------------------------------------------------------------------------------------------
) as

    l_xml_doc          clob;
    l_status           varchar2(4000);
    v_line             varchar2(1000);
    v_empno            number(4);
    v_ename            varchar2(10);
    v_sal              number(7, 2);
    v_dname            varchar2(14);
    l_doc_url          clob;
    l_counter          number := 0;
    l_data_counter     number := 1;
    l_insert_row       mart_dataquery_dec_ll%rowtype := null;
    row_mart_dataquery mart_dataquery_dec_ll%rowtype;
    counter            number := 0;
    l_runid            number;
    l_version          number;
    l_master_id        number := 0;
    l_error_message    varchar2(4000) := null;
    l_signal_status    number := 1;
begin
    halo_db_logger.write_log('OPEN FDA', 'HALO', null, 'GOM_SIGNAL_DATA_INSERT_CALL', 2,
                             'Entry to Proc. p_presigned_url:' || p_presigned_url);

    l_master_id := p_master_id;
    l_doc_url := p_presigned_url;
    l_version := p_version;
    begin
        l_xml_doc := gom_download_url_object_clob(p_object_url => l_doc_url);
        halo_db_logger.write_log('OPEN FDA',
                                 'HALO',
                                 null,
                                 'GOM_SIGNAL_DATA_INSERT_CALL',
                                 1,
                                 'Document: '
                                 || dbms_lob.substr(l_xml_doc, 2000));

    exception
        when others then
            l_status := 'Unable to retrieve the csv data from given URL.  Unhandled exception: '
                        || sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('OPEN FDA', 'HALO', null, 'GOM_SIGNAL_DATA_INSERT_CALL', 4,
                                     l_status);
            raise;
    end;

    begin
        for csv_line in (
            select
                column_value as ldata
            from
                sf_parse((l_xml_doc),
                         chr(10))
        ) loop
            /* PSP, 14-01-2023, Only log every 1000 row - generates massive logging for INFO only if logging all */

            if remainder(counter, 1000) = 0 then
                halo_db_logger.write_log('OPEN FDA', 'HALO', null, 'GOM_SIGNAL_DATA_INSERT_CALL', 2,
                                         'Fetching Line #:'
                                         || counter
                                         || 'LINE DATA:'
                                         || csv_line.ldata);
            end if;

            if csv_line.ldata is not null then
                if ( counter != 0 ) then
                    for csv_col in (
                        select
                            column_value as coldata
                        from
                            sf_parse((csv_line.ldata), ',')
                    ) loop
                        /* PSP, 14-01-2023, turned off - generates massive logging for INFO only */

                        /* halo_db_logger.write_log('OPEN FDA', 'HALO', NULL, 'GOM_SIGNAL_DATA_INSERT_CALL', 2,

                            'Fetching Column #:'

                            || l_data_counter

                            || '. Column Data:'

                            || csv_col.coldata); */

                        csv_col.coldata := replace(csv_col.coldata, '"', '');
                        row_mart_dataquery.product_strength := null;
                        row_mart_dataquery.product_form := null;
                        case
                            when ( l_data_counter = 1 ) then
                                row_mart_dataquery.case_number := csv_col.coldata;
                            when ( l_data_counter = 2 ) then
                                row_mart_dataquery.case_initial_receipt_date := to_date ( substr(csv_col.coldata, 1, 10), 'YYYY-MM-DD'
                                );

                                row_mart_dataquery.case_latest_receipt_date := to_date ( substr(csv_col.coldata, 1, 10), 'YYYY-MM-DD'
                                );

                            when ( l_data_counter = 3 ) then
                                row_mart_dataquery.case_country := csv_col.coldata;
                            when ( l_data_counter = 4 ) then
                                row_mart_dataquery.event_seriousness_congenital := csv_col.coldata;
                            when ( l_data_counter = 5 ) then
                                row_mart_dataquery.event_seriousness_death := csv_col.coldata;
                            when ( l_data_counter = 6 ) then
                                row_mart_dataquery.event_seriousness_disabling := csv_col.coldata;
                            when ( l_data_counter = 7 ) then
                                row_mart_dataquery.event_seriousness_hosp := csv_col.coldata;
                            when ( l_data_counter = 8 ) then
                                row_mart_dataquery.event_seriousness_lt := csv_col.coldata;
                            when ( l_data_counter = 9 ) then
                                row_mart_dataquery.event_seriousness_other := csv_col.coldata;
                            when ( l_data_counter = 10 ) then
                                row_mart_dataquery.case_serious := csv_col.coldata;
                            when ( l_data_counter = 11 ) then
                                row_mart_dataquery.patient_age_group := csv_col.coldata;
                            when ( l_data_counter = 12 ) then
                                row_mart_dataquery.patient_sex := csv_col.coldata;
                            when ( l_data_counter = 13 ) then
                                row_mart_dataquery.product_api := csv_col.coldata;
                                row_mart_dataquery.substance_group_name := csv_col.coldata;
                            when ( l_data_counter = 14 ) then
                                row_mart_dataquery.product_name_as_coded := csv_col.coldata;
                            when ( l_data_counter = 15 ) then
                                row_mart_dataquery.product_role := csv_col.coldata;
                            when ( l_data_counter = 16 ) then
                                row_mart_dataquery.event_pt := csv_col.coldata;
                            when ( l_data_counter = 17 ) then
                                row_mart_dataquery.event_outcome := csv_col.coldata;
                            when ( l_data_counter = 18 ) then
                                row_mart_dataquery.product_strength := csv_col.coldata;
                            when ( l_data_counter = 19 ) then
                                row_mart_dataquery.product_form := csv_col.coldata;
                            else
                                null;
                        end case;

                        l_data_counter := l_data_counter + 1;
                    end loop;

                    l_data_counter := 1;
                    begin
                        insert into mart_dataquery_dec_ll (
                            case_master_id,
                            case_number,
                            case_initial_receipt_date,
                            case_latest_receipt_date,
                            case_country,
                            event_seriousness_congenital,
                            event_seriousness_death,
                            event_seriousness_disabling,
                            event_seriousness_hosp,
                            event_seriousness_lt,
                            event_seriousness_other,
                            case_serious,
                            patient_age,
                            patient_age_group,
                            patient_sex,
                            product_role,
                            run_master_id,
                            run_revision,
                            product_name_as_coded,
                            event_outcome,
                            case_source,
                            source,
                            event_soc,
                            event_soc_code,
                            event_hlgt,
                            event_hlgt_code,
                            event_hlt,
                            event_hlt_code,
                            event_pt,
                            event_pt_code,
                            event_llt,
                            event_llt_code,
                            substance_group_name,
                            product_api,
                            product_strength,
                            product_form,
                            nullified
                        ) values ( null,
                                   row_mart_dataquery.case_number,
                                   row_mart_dataquery.case_initial_receipt_date,
                                   row_mart_dataquery.case_initial_receipt_date,
                                   row_mart_dataquery.case_country,
                                   decode(row_mart_dataquery.event_seriousness_congenital, '1', 'Yes', 'No'),
                                   decode(row_mart_dataquery.event_seriousness_death, '1', 'Yes', 'No'),
                                   decode(row_mart_dataquery.event_seriousness_disabling, '1', 'Yes', 'No'),
                                   decode(row_mart_dataquery.event_seriousness_hosp, '1', 'Yes', 'No'),
                                   decode(row_mart_dataquery.event_seriousness_lt, '1', 'Yes', 'No'),
                                   decode(row_mart_dataquery.event_seriousness_other, '1', 'Yes', 'No'),
                                   decode(row_mart_dataquery.case_serious, 1, 'Serious', 2, 'Non-Serious'),
                                   row_mart_dataquery.patient_age,
                                   decode(row_mart_dataquery.patient_age_group, '1', 'Neonate', '2', 'Infant',
                                          '3', 'Child', '4', 'Adolescent', '5',
                                          'Adult', '6', 'Elderly'),
                                   decode(row_mart_dataquery.patient_sex, '1', 'Male', '2', 'Female'),
                                   row_mart_dataquery.product_role,
                                   l_master_id,
                                   l_version,
                                   row_mart_dataquery.product_name_as_coded,
                                   decode(row_mart_dataquery.event_outcome, '1', 'Resolved', '2', 'Improved',
                                          '3', 'Unchanged', '4', 'Lasting Damage', '5',
                                          'Fatal', '6', 'Unknown'),
                                   'Spontaneous',
                                   upper(l_source),
                                            -- MedDRA columns are handled in post processing

                                   null,
                                   null,
                                   null,
                                   null,
                                   null,
                                   null,
                                            -- MedDRA columns are handled in post processing

                                   row_mart_dataquery.event_pt,
                                   null,
                                   null,
                                   null,
                                   row_mart_dataquery.substance_group_name,
                                   row_mart_dataquery.product_api,
                                   row_mart_dataquery.product_strength, -- Strength
                                   row_mart_dataquery.product_form, -- Formulation
                                   0                     -- Nullified
                                    );

                    exception
                        when others then
                            l_status := 'Unable to insert data in MART_DATAQUERY_DEC_ll .  Unhandled exception: '
                                        || sqlerrm
                                        || chr(13)
                                        || chr(10)
                                        || dbms_utility.format_error_backtrace();

                            halo_db_logger.write_log('OPEN FDA', 'HALO', null, 'GOM_SIGNAL_DATA_INSERT_CALL', 4,
                                                     l_status);
                            raise;
                    end;

                end if;

            end if;

            counter := counter + 1;
        end loop;
    exception
        when others then
            l_status := 'Unable to parse data.  Unhandled exception: '
                        || sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('OPEN FDA', 'HALO', null, 'GOM_SIGNAL_DATA_INSERT_CALL', 4,
                                     l_status);
            raise;
    end;

    halo_db_logger.write_log('OPEN FDA', 'HALO', null, 'GOM_SIGNAL_DATA_INSERT_CALL', 1,
                             'Done. Parsed '
                             || counter
                             || ' lines.');

    return;
end;
/

