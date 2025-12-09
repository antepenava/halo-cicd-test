-- liquibase formatted sql
-- changeset HALO:1764246524050 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_signal_device_data_insert_call.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_signal_device_data_insert_call.sql:null:dd50f3676dc69361e78f4b6713f3ef6841b5be24:create

create or replace procedure halo.gom_signal_device_data_insert_call (
    p_presigned_url in clob,
    p_master_id     in number,
    p_version       in number
-------------------------------------------------------------------------------------------------------------------- 
-- Purpose:            Adds signal data from external sources to HALO
-- Input/Output:       p_presigned_url: URL of the signal data, p_master_id: Signal run record, p_revision: Revision of p_master_id
--                     
-- Author:             ARYAN GOEL
-- Changes:            
--------------------------------------------------------------------------------------------------------------------  
) as

    l_xml_doc          clob;
    l_status           varchar2(4000);
    l_doc_url          clob;
    l_data_counter     number := 1;
    row_mart_dataquery mart_dataquery_dec_device_ll%rowtype;
    counter            number := 0;
    l_version          number;
    l_master_id        number := 0;
begin
    halo_db_logger.write_log('MAUDE', 'HALO', null, 'GOM_SIGNAL_DEVICE_DATA_INSERT_CALL', 2,
                             'Entry to Proc. p_presigned_url:' || p_presigned_url);

    l_master_id := p_master_id;
    l_doc_url := p_presigned_url;
    l_version := p_version;
    begin
        l_xml_doc := gom_download_url_object_clob(p_object_url => l_doc_url);
        halo_db_logger.write_log('MAUDE',
                                 'HALO',
                                 null,
                                 'GOM_SIGNAL_DEVICE_DATA_INSERT_CALL',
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

            halo_db_logger.write_log('MAUDE', 'HALO', null, 'GOM_SIGNAL_DEVICE_DATA_INSERT_CALL', 4,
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
            halo_db_logger.write_log('MAUDE', 'HALO', null, 'GOM_SIGNAL_DEVICE_DATA_INSERT_CALL', 2,
                                     'Fetching Line #:'
                                     || counter
                                     || 'LINE DATA:'
                                     || csv_line.ldata);

            if csv_line.ldata is not null then
                if ( counter != 0 ) then
                    for csv_col in (
                        select
                            column_value as coldata
                        from
                            sf_parse((csv_line.ldata), ',')
                    ) loop
                        halo_db_logger.write_log('MAUDE', 'HALO', null, 'GOM_SIGNAL_DEVICE_DATA_INSERT_CALL', 2,
                                                 'Fetching Column #:'
                                                 || l_data_counter
                                                 || '. Column Data:'
                                                 || csv_col.coldata);

                        csv_col.coldata := replace(csv_col.coldata, '"', '');
                        case
                            when ( l_data_counter = 1 ) then
                                row_mart_dataquery.product_as_reported := csv_col.coldata;
                            when ( l_data_counter = 2 ) then
                                row_mart_dataquery.case_initial_receipt_date := to_date ( substr(csv_col.coldata, 1, 10), 'YYYY-MM-DD'
                                );

                                row_mart_dataquery.case_latest_receipt_date := to_date ( substr(csv_col.coldata, 1, 10), 'YYYY-MM-DD'
                                );

                            when ( l_data_counter = 3 ) then
                                row_mart_dataquery.case_incident_classification := csv_col.coldata;
                            when ( l_data_counter = 5 ) then
                                row_mart_dataquery.case_report_type := csv_col.coldata;
                            when ( l_data_counter = 6 ) then
                                row_mart_dataquery.case_reference_number := csv_col.coldata;
                            when ( l_data_counter = 7 ) then
                                row_mart_dataquery.source := csv_col.coldata;
                            when ( l_data_counter = 8 ) then
                                row_mart_dataquery.patient_age := csv_col.coldata;
                            when ( l_data_counter = 9 ) then
                                row_mart_dataquery.patient_sex := csv_col.coldata;
                            else
                                null;
                        end case;

                        l_data_counter := l_data_counter + 1;
                    end loop;

                    l_data_counter := 1;
                    begin
                        insert into mart_dataquery_dec_device_ll (
                            case_initial_receipt_date,
                            case_latest_receipt_date,
                            patient_age,
                            patient_sex,
                            case_incident_classification,
                            case_report_type,
                            case_reference_number,
                            run_master_id,
                            run_revision,
                            product_as_reported,
                            source
                        ) values ( row_mart_dataquery.case_initial_receipt_date,
                                   row_mart_dataquery.case_initial_receipt_date,
                                   row_mart_dataquery.patient_age,
                                   row_mart_dataquery.patient_sex,
                                   row_mart_dataquery.case_incident_classification,
                                   row_mart_dataquery.case_report_type,
                                   row_mart_dataquery.case_reference_number,
                                   l_master_id,
                                   l_version,
                                   row_mart_dataquery.product_as_reported,
                                   row_mart_dataquery.source );

                        commit;
                    exception
                        when others then
                            l_status := 'Unable to insert data in MART_DATAQUERY_DEC_device_ll .  Unhandled exception: '
                                        || sqlerrm
                                        || chr(13)
                                        || chr(10)
                                        || dbms_utility.format_error_backtrace();

                            halo_db_logger.write_log('MAUDE', 'HALO', null, 'GOM_SIGNAL_DEVICE_DATA_INSERT_CALL', 4,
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

            halo_db_logger.write_log('MAUDE', 'HALO', null, 'GOM_SIGNAL_DEVICE_DATA_INSERT_CALL', 4,
                                     l_status);
            raise;
    end;

    halo_db_logger.write_log('MAUDE', 'HALO', null, 'GOM_SIGNAL_DEVICE_DATA_INSERT_CALL', 1,
                             'Done. Parsed '
                             || counter
                             || ' lines.');

    return;
end;
/

