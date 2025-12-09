-- liquibase formatted sql
-- changeset HALO:1764246488846 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_get_casuality.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_get_casuality.sql:null:f0066ad26e3c572dd794b81e5b7d9a50331a7dfd:create

create or replace procedure halo.gom_get_casuality (
    p_wf_task_instance_id in number
) as

    l_master_id               number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_revision                number := gom_current_prec_revision(l_master_id);
    l_id                      gom_attachment.id%type := null;
    v_errorstring             varchar2(4000);
    l_wf_task_instance_taskid gom_wf_task_instance.wf_task_instance_taskid%type;
    l_nexttask_id             number;
    total_count_record        number;
    cursor product_cursor is
    select
        id      as product_id,
        g_k_2_2 as product_name
    from
        gom_e2br3_g_k
    where
            master_id = l_master_id
        and g_k_1 = 1
        and revision = l_revision
        and g_k_2_2 is not null;

    cursor event_cursor is
    select
        id      as event_id,
        e_i_1_2 as coded_event_term
    from
        gom_e2br3_e
    where
            master_id = l_master_id
        and revision = l_revision
        and e_i_1_2 is not null;

    product_name              varchar2(500);
    coded_event_term          varchar2(500);
    payload                   clob;
    first_entry               boolean := true;
    p_json_input              clob;
    p_api_response            clob;
    v_seq_num                 number := 1;
    product_id                number;
    event_id                  number;
    l_new_master_id           number;  -- Ensure this variable is defined
    v_fk_drug                 number;
    v_fk_event                number;
    exsist_master_id          number;
begin
    if gom_case_blinding_status(
        p_master_id => l_master_id,
        p_revision  => l_revision
    ) <> 'BLINDED' then
        for prod_rec in product_cursor loop
            product_name := prod_rec.product_name;
--            PRODUCT_ID := prod_rec.PRODUCT_ID;
--             DBMS_OUTPUT.PUT_LINE(PRODUCT_SEQ_NUM);
            for event_rec in event_cursor loop
                coded_event_term := event_rec.coded_event_term;
--                EVENT_ID := event_rec.EVENT_ID;

                payload := '[';
                payload := payload
                           || '{
                    "product_name": "'
                           || product_name
                           || '",
                    "coded_event_term": "'
                           || coded_event_term
                           || '"
                }';

                payload := payload || ']';  -- Wrap payload with brackets
                dbms_output.put_line(payload);
                causality_predictor(
                    p_json_input   => payload,
                    p_api_response => p_api_response
                );
                dbms_output.put_line(p_api_response);
                for case_rec in (
                    select
                        *
                    from
                        json_table ( p_api_response, '$[*]'
                            columns (
                                g_k_9_i_1 path '$.event',
                                probability path '$.predicted_class_probability',
                                g_k_9_i_2_r_3 path '$.prediction'
                            )
                        )
                ) loop
                    begin
                        select
                            count(master_id)
                        into exsist_master_id
                        from
                            gom_e2br3_g_k_9_i
                        where
                                master_id = l_master_id
                            and revision = l_revision
                            and rownum = 1
                            and event_id = event_rec.event_id
                            and product_id = prod_rec.product_id;

                    exception
                        when no_data_found then
                            exsist_master_id := 0;
                    end;

                    begin
                        if exsist_master_id = 0 then
                            dbms_output.put_line('INSERTING');
                            insert into gom_e2br3_g_k_9_i (
                                id,
                                seq_num,
                                master_id,
                                revision,
                                g_k_9_i_1,
                                g_k_9_i_2_r_1,
                                g_k_9_i_2_r_2,
                                g_k_9_i_2_r_3,
                                product_id,
                                event_id,
                                last_modified_date
                            ) values ( gom_e2br3_g_k_9_i_seq.nextval,
                                       v_seq_num,
                                       l_master_id,  -- Ensure this variable is properly set
                                       l_revision,
                                       case_rec.g_k_9_i_1,
                                       'MAH',
                                       'Algorithm',
                                       case_rec.g_k_9_i_2_r_3,
                                       prod_rec.product_id,
                                       event_rec.event_id,
                                       current_timestamp );

                            commit;
                            dbms_output.put_line('INSERTED');
                            v_seq_num := v_seq_num + 1;
                            gom_update_task_notes(
                                p_instance_id  => p_wf_task_instance_id,
                                p_flag         => null,
                                p_notes        => 'Causality added for '
                                           || case_rec.g_k_9_i_1
                                           || '-'
                                           || v_fk_drug
                                           || '-'
                                           || v_fk_event,
                                p_pending_jobs => 0
                            );

                        else
                            update gom_e2br3_g_k_9_i
                            set
                                g_k_9_i_2_r_3 = case_rec.g_k_9_i_2_r_3
                            where
                                    master_id = l_master_id
                                and revision = l_revision
                                and g_k_9_i_2_r_3 is null
                                and event_id = event_rec.event_id
                                and product_id = prod_rec.product_id;

                            commit;
                            gom_update_task_notes(
                                p_instance_id  => p_wf_task_instance_id,
                                p_flag         => null,
                                p_notes        => 'Causality updated for '
                                           || case_rec.g_k_9_i_1
                                           || '-'
                                           || v_fk_drug
                                           || '-'
                                           || v_fk_event,
                                p_pending_jobs => 0
                            );

                        end if;

                    exception
                        when others then
                            v_errorstring := 'ERROR:  Unexpected error while getting causality.'
                                             || sqlerrm
                                             || chr(13)
                                             || chr(10)
                                             || dbms_utility.format_error_backtrace();

                            halo_db_logger.write_log('Get Causality', 'HALO', 'GOM_GET_CASUALITY', 'GOM_GET_CASUALITY', 4,
                                                     v_errorstring);
                    end;

                end loop;

            end loop;

        end loop;

    end if;
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'ERROR: Unexpected error while getting causality.',
            p_pending_jobs => 0
        );

        v_errorstring := 'ERROR:  Unexpected error while getting causality.'
                         || sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace();

        halo_db_logger.write_log('Get Causality', 'HALO', 'GOM_GET_CASUALITY', 'GOM_GET_CASUALITY', 4,
                                 v_errorstring);
end gom_get_casuality;
/

