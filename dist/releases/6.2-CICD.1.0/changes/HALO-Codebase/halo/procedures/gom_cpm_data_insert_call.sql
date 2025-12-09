-- liquibase formatted sql
-- changeset HALO:1764324917436 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_cpm_data_insert_call.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_cpm_data_insert_call.sql:null:33c6cfd3cd701ecd8059f0344548567e5c215736:create

create or replace procedure halo.gom_cpm_data_insert_call (
    v_json_text clob,
    p_result    out clob
) as
    -- Variables for logging
    v_log_message     varchar2(4000);
    v_skipped_records varchar2(4000) := ''; 
    -- Collection for batch processing
    type t_record_type is record (
            l_date                        varchar2(20),
            l_region                      varchar2(255),
            l_country                     varchar2(255),
            l_product                     varchar2(255),
            l_formulation                 varchar2(255),
            l_strength                    varchar2(255),
            l_pcs                         number(20),
            l_treatments                  number(20),
            l_treatment_cycles            number(20),
            l_patients                    number(20),
            l_doses                       number(20),
            l_number_of_devices_on_market number(20)
    );
    type t_records_array is
        table of t_record_type;
    v_records         t_records_array := t_records_array();
    -- Variable for sequence value
    v_sequence_value  number;
begin
    -- Log start of the procedure
    halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_CPM_DATA_INSERT_CALL', 2,
                             'JSON INSERTION - Start');
    -- Start a transaction
    begin
        -- Process JSON data and populate the collection
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$[*]'
                    columns (
                        l_date varchar2 ( 20 ) path '$.receipt_date',
                        l_region varchar2 ( 255 ) path '$.region',
                        l_country varchar2 ( 255 ) path '$.country',
                        l_product varchar2 ( 255 ) path '$.product',
                        l_formulation varchar2 ( 255 ) path '$.formulation',
                        l_strength varchar2 ( 255 ) path '$.strength',
                        l_pcs number ( 20 ) path '$.pcs',
                        l_treatments number ( 20 ) path '$.treatments',
                        l_treatment_cycles number ( 20 ) path '$.treatment_cycles',
                        l_patients number ( 20 ) path '$.patients',
                        l_doses number ( 20 ) path '$.doses',
                        l_number_of_devices_on_market number ( 20 ) path '$.number_of_devices_on_market'
                    )
                )
        ) loop
            -- Check if the 'product' key is missing
            if case_rec.l_product is null then
                -- Log the error and record the skipped record
                v_skipped_records := v_skipped_records
                                     || '"Error": Invalid JSON format. Please recheck payload data'
                                     || chr(10); -- Add newline character for multiple skipped records
                continue; -- Skip to the next record if any key is missing
            end if;
            -- Convert the date string to a DATE type using TO_DATE
            case_rec.l_date := to_date ( case_rec.l_date, 'DD-MON-YYYY' );
            -- Get the next value from the sequence
            select
                seq_sales_mart_dataqueryrun_dec_ll_product_id.nextval
            into v_sequence_value
            from
                dual;
            -- Add the record to the collection
            v_records.extend;
            v_records(v_records.last) := case_rec;
        end loop;
        -- Insert records only if there is data to insert
        if v_records.count > 0 then
            -- Use a MERGE statement to insert or update records
            for i in 1..v_records.count loop
                begin
                    merge into sales_mart_dataqueryrun_dec_ll dst
                    using (
                        select
                            v_records(i).l_date                        as receipt_date,
                            v_records(i).l_region                      as region,
                            v_records(i).l_country                     as country,
                            v_records(i).l_product                     as product,
                            v_records(i).l_formulation                 as formulation,
                            v_records(i).l_strength                    as strength,
                            v_records(i).l_pcs                         as pcs,
                            v_records(i).l_treatments                  as treatments,
                            v_records(i).l_treatment_cycles            as treatment_cycles,
                            v_records(i).l_patients                    as patients,
                            v_records(i).l_doses                       as doses,
                            v_records(i).l_number_of_devices_on_market as number_of_devices_on_market
                        from
                            dual
                    ) src on ( ( dst.receipt_date = src.receipt_date
                                 or ( dst.receipt_date is null
                                      and src.receipt_date is null ) )
                               and ( dst.region = src.region
                                     or ( dst.region is null
                                          and src.region is null ) )
                               and ( dst.country = src.country
                                     or ( dst.country is null
                                          and src.country is null ) )
                               and ( dst.product = src.product
                                     or ( dst.product is null
                                          and src.product is null ) )
                               and ( dst.formulation = src.formulation
                                     or ( dst.formulation is null
                                          and src.formulation is null ) )
                               and ( dst.strength = src.strength
                                     or ( dst.strength is null
                                          and src.strength is null ) )
                               and ( dst.pcs = src.pcs
                                     or ( dst.pcs is null
                                          and src.pcs is null ) )
                               and ( dst.treatments = src.treatments
                                     or ( dst.treatments is null
                                          and src.treatments is null ) )
                               and ( dst.treatment_cycles = src.treatment_cycles
                                     or ( dst.treatment_cycles is null
                                          and src.treatment_cycles is null ) )
                               and ( dst.patients = src.patients
                                     or ( dst.patients is null
                                          and src.patients is null ) )
                               and ( dst.doses = src.doses
                                     or ( dst.doses is null
                                          and src.doses is null ) )
                               and ( dst.number_of_devices_on_market = src.number_of_devices_on_market
                                     or ( dst.number_of_devices_on_market is null
                                          and src.number_of_devices_on_market is null ) ) )
                    when matched then
                        -- Update existing record if it already exists
                     update
                    set dst.cretaed_date = sysdate,
                        dst.updated_date = sysdate
                    when not matched then
                        -- Insert new record if it doesn't exist
                    insert (
                        product_id,
                        receipt_date,
                        source,
                        region,
                        country,
                        product,
                        formulation,
                        strength,
                        pcs,
                        treatments,
                        treatment_cycles,
                        patients,
                        doses,
                        number_of_devices_on_market,
                        cretaed_date,
                        updated_date,
                        created_by,
                        updated_by,
                        entity_id )
                    values
                        ( seq_sales_mart_dataqueryrun_dec_ll_product_id.nextval,
                          src.receipt_date,
                          'Sales data',
                          src.region,
                          src.country,
                          src.product,
                          src.formulation,
                          src.strength,
                          src.pcs,
                          src.treatments,
                          src.treatment_cycles,
                          src.patients,
                          src.doses,
                          src.number_of_devices_on_market,
                          sysdate,
                          sysdate,
                          null,
                          null,
                          5 );

                exception
                    when dup_val_on_index then
                        -- Log the duplicate record
                        v_skipped_records := v_skipped_records
                                             || 'Duplicate record found for product '
                                             || v_records(i).l_product
                                             || chr(10); -- Add newline character for multiple skipped records
                        continue; -- Skip to the next record
                end;
            end loop;
            -- Commit after insert
            commit;
            -- Log success
            v_log_message := '{'
                             || chr(10)
                             || '"Message": "Data inserted successfully.'
                             || chr(10)
                             || v_skipped_records
                             || '}';

            halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_CPM_DATA_INSERT_CALL', 2,
                                     '"Message": "Data inserted successfully.' || v_skipped_records);
            -- Set the result message to include the skipped records message
            p_result := v_log_message;
        else
            -- Log no data to insert
            v_log_message := '{'
                             || chr(10)
                             || '"Message": No data to insert.'
                             || chr(10)
                             || v_skipped_records
                             || '}';

            halo_db_logger.write_log('REST',
                                     'HALO',
                                     'AGREEMENT',
                                     'GOM_CPM_DATA_INSERT_CALL',
                                     2,
                                     '"Message": No data to insert.'
                                     || chr(10)
                                     || v_skipped_records);
            -- Set the result message to include the skipped records message
            p_result := v_log_message;
        end if;

    exception
        when others then
            -- Log unhandled errors
            v_log_message := 'Unhandled error occurred: '
                             || substr(sqlerrm, 1, 1000);
            halo_db_logger.write_log('REST',
                                     'HALO',
                                     'AGREEMENT',
                                     'GOM_CPM_DATA_INSERT_CALL',
                                     2,
                                     'Unhandled error occurred:'
                                     || chr(10)
                                     || v_log_message);
            -- Rollback the transaction on error
            rollback;
            -- Log the error
            v_log_message := '{ Message:'
                             || v_log_message
                             || '}';
            halo_db_logger.write_log('REST',
                                     'HALO',
                                     'AGREEMENT',
                                     'GOM_CPM_DATA_INSERT_CALL',
                                     2,
                                     'Unhandled error occurred:'
                                     || chr(10)
                                     || v_log_message);
            -- Return the error message
            p_result := v_log_message;
    end;

end gom_cpm_data_insert_call;
/

