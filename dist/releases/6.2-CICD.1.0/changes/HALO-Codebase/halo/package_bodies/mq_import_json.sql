-- liquibase formatted sql
-- changeset HALO:1764246385530 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\mq_import_json.sql
-- sqlcl_snapshot src/database/halo/package_bodies/mq_import_json.sql:null:ef9806ba7c1d5bf4ace2b9fb16af8f17b80d0217:create

create or replace package body halo.mq_import_json as
/******************************************************************************
   NAME:       MQ_IMPORT_JSON
   PURPOSE:    To import MQ JSON data to HALO
   AUTHOR:     ARYAN GOEL (package).

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2022/07/22  ARYAN      1. Created this package

******************************************************************************/

 -- *************************************************** UTILITY CODE ***************************************************

    procedure write_log (
        p_procedurename in varchar2,
        p_loglevel      in number,
        p_text          in varchar2
    ) is
    begin
        halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, p_procedurename, p_loglevel,
                                 p_text);
    end;

    procedure log_error (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_error, p_logtext);
    end;

    procedure log_warn (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_warn, p_logtext);
    end;

    procedure log_info (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_info, p_logtext);
    end;

    procedure log_debug (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_debug, p_logtext);
    end;

    procedure mq_data_insert (
        p_json_text     clob,
        v_json_response out clob
    ) is

        l_wf_id          number := halo.gom_get_common_profile_value('Term Collection Import', 'Import Workflow ID');
        l_org_id         number := halo.gom_get_common_profile_value('Term Collection Import', 'Import Orgentity ID');
        l_master_type    number;
        l_new_master_id  number;
        l_revision       number;
        l_meddra_version varchar2(20);
        v_msg_pk         number;
        l_mq_code        number;
        l_json_response  clob;
    begin
        log_info('MQ_DATA_INSERT', 'JSON INSERTING INTO MQ MESSAGE TABLE...');
        v_msg_pk := seq_mq_message_pk.nextval;
        insert /*+ NOPARALLEL NO_CPU_COSTING NO_STATEMENT_QUEUING */ into mq_message (
            mq_message_id,
            content_request,
            session_id,
            request_timestamp,
            sender
        ) values ( v_msg_pk,
                   case
                       when k_save_msg_clobs = 1 then
                           p_json_text
                       else
                           null
                   end,
                   dbms_session.unique_session_id,
                   current_timestamp,
                   null );

        commit;
        log_info('MQ_DATA_INSERT', 'Start MQ LIST JSON PARSING..');

                    -- Step 1: Parsing MQ List JSON
        for mq_rec in (
            select
                *
            from
                json_table ( p_json_text, '$'
                    columns
                        mq_code varchar2 path '$.QUERY_CODE',
                        mq_name varchar2 ( 400 ) path '$.MQ_NAME',
                        mq_type varchar2 ( 1000 ) path '$.MQ_TYPE',
                        mq_desc varchar2 ( 1600 ) path '$.MQ_DESCRIPTION',
                        meddra_version varchar2 ( 20 ) path '$.MEDDRA_VERSION',
                        status varchar2 ( 1 ) path '$.STATUS',
                        mq_algorithm varchar2 ( 1 ) path '$.MQ_ALGORITHM'
                )
        ) loop
            l_meddra_version := mq_rec.meddra_version;

                         -- storing the exsisting master_id into variable l_new_master_id
            begin
                select
                    master_id
                into l_new_master_id
                from
                    gom_process_master
                where
                        source_system_ref = mq_rec.mq_code
                    and master_wf_id = l_wf_id;

            exception
                when others then
                    l_new_master_id := null;
            end;

            log_info('MQ_DATA_INSERT', 'MQ_TYPE' || mq_rec.mq_type);
--                         DBMS_OUTPUT.PUT_LINE(MQ_REC.MQ_TYPE);

                         -- checking if the record exsist then update the record if record doesn't exsist create the record
            if l_new_master_id is null then
                halo_db_logger.write_log('MQ', 'HALO', null, 'MQ_IMPORT_JSON', 1,
                                         'CREATING NEW RECORD FOR MQ: ' || mq_rec.mq_code);

                            --select the master_type value
                begin
                    select
                        lv_numval1
                    into l_master_type
                    from
                        gom_lv
                    where
                            lv_refid = 10
                        and upper(lv_charval1) = upper(mq_rec.mq_type)
                        and lv_numval2 = l_wf_id;

                exception
                    when others then
                        l_master_type := null;
                end;

                log_info('MQ_DATA_INSERT', 'MQ_TYPE' || l_master_type);
--                            DBMS_OUTPUT.PUT_LINE(l_master_type);
--                            LOG_INFO ('MQ_DATA_INSERT', 'CREATING NEW RECORD: ' || l_new_master_id ||' FOR MQ: ' || MQ_REC.MQ_CODE ||' l_org_id: ' 
--                            ||l_org_id || '  MQ_REC.MQ_NAME: ' ||  MQ_REC.MQ_NAME
--                            ||'l_wf_id' ||l_wf_id
--                            ||'MQ_REC.MQ_DESC' ||MQ_REC.MQ_DESC
--                            ||'l_master_type' ||l_master_type
--                            ||'MQ_REC.MQ_CODE' ||MQ_REC.MQ_CODE);
                gom_create_new_record(
                    p_parent_id      => null,
                    p_wf_coreprocess => 20,
                    p_org_dest_id    => null,
                    p_orgentity_id   => l_org_id,
                    p_territory_id   => null,
                    p_product_id     => null,
                    p_title          => mq_rec.mq_name,
                    p_wf_id          => l_wf_id,
                    p_description    => mq_rec.mq_desc,
                    p_type           => l_master_type,
                    p_comments       => null,
                    p_new_record     => l_new_master_id,   -- OUT parameter!  This overwrites l_new_master_id, which was set to p_master_id
                    p_schedule       => 0,
                    p_source_id      => mq_rec.mq_code,
                    p_source_notes   => null,
                    p_wf_task_id     => null -- We do not schedule - that is done by the caller proc.
                );

                log_info('MQ_DATA_INSERT', 'NEW RECORD CREATED: '
                                           || l_new_master_id
                                           || ' FOR MQ: '
                                           || mq_rec.mq_code);
            else
                halo_db_logger.write_log('MQ', 'HALO', null, 'MQ_IMPORT_JSON', 1,
                                         'RECORD ALREADY EXSIST: '
                                         || l_new_master_id
                                         || ' FOR MQ: '
                                         || mq_rec.mq_code);
                            --select the master_type value if the record already exsist
                begin
                    select
                        lv_numval1
                    into l_master_type
                    from
                        gom_lv
                    where
                            lv_refid = 10
                        and upper(lv_charval1) = upper(mq_rec.mq_type)
                        and lv_numval2 = l_wf_id;

                exception
                    when others then
                        l_master_type := null;
                end;

                log_info('MQ_DATA_INSERT', 'MQ_TYPE' || l_master_type);
--                            DBMS_OUTPUT.PUT_LINE(l_master_type);
                update gom_process_master
                set
                    master_title = mq_rec.mq_name
                where
                        master_id = l_new_master_id
                    and ( master_title is null
                          or master_title != mq_rec.mq_name );

                if sql%rowcount > 0 then
                    halo_db_logger.write_log('MQ', 'HALO', null, 'MQ_IMPORT_JSON', 1,
                                             'UPDATED MASTER_TITLE TO '
                                             || mq_rec.mq_name
                                             || ' FOR MQ: '
                                             || mq_rec.mq_code);
                end if;

                update gom_process_master
                set
                    master_description = mq_rec.mq_desc
                where
                        master_id = l_new_master_id
                    and ( master_description is null
                          or lower(master_description) != lower(mq_rec.mq_desc) );

                if sql%rowcount > 0 then
                    halo_db_logger.write_log('MQ', 'HALO', null, 'MQ_IMPORT_JSON', 1,
                                             'UPDATED MASTER_DESCRIPTION TO '
                                             || mq_rec.mq_desc
                                             || ' FOR MQ: '
                                             || mq_rec.mq_code);
                end if;

                update gom_process_master
                set
                    master_type = l_master_type
                where
                        master_id = l_new_master_id
                    and ( master_type is null
                          or master_type != l_master_type );

                if sql%rowcount > 0 then
                    halo_db_logger.write_log('MQ', 'HALO', null, 'MQ_IMPORT_JSON', 1,
                                             'UPDATED MASTER_TYPE TO '
                                             || l_master_type
                                             || ' FOR MQ: '
                                             || mq_rec.mq_code);
                end if;

                            --delete the previous record from TERM_LEVEL_X_COLLECTION if exsist 

                delete from term_level_x_collection
                where
                    collection_id = l_new_master_id;

                            --json_response_creation
                l_revision := gom_current_prec_revision(l_new_master_id);
                l_json_response := l_json_response
                                   || '{"MQ_CODE": "'
                                   || mq_rec.mq_code
                                   || '", "HALO_MASTER_ID": "'
                                   || l_new_master_id
                                   || '", "REVISION": "'
                                   || l_revision
                                   || '", "STATUS": "SUCCESSFUL INSERTION OF MQ"}';

            end if;

        end loop;

        commit;

                    -- Step 2: Parsing MQ Contet JSON
        log_info('MQ_DATA_INSERT', 'Start MQ CONTENT JSON PARSING..');
        for mq_content_rec in (
            select
                *
            from
                json_table ( p_json_text, '$.MQ_CONTENT[*]'
                    columns
                        mq_code varchar2 path '$.MQ_CODE',
                        term_code number path '$.TERM_CODE',
                        term_name varchar2 ( 250 ) path '$.TERM_NAME',
                        term_level varchar2 ( 4 ) path '$.TERM_LEVEL',
                        term_scope varchar2 ( 12 ) path '$.TERM_SCOPE',
                        selection_type varchar2 ( 10 ) path '$.SELECTION_TYPE',
                        language_code varchar2 ( 5 ) path '$.LANGUAGE_CODE'
                )
        ) loop
            begin
                select
                    master_id
                into l_new_master_id
                from
                    gom_process_master
                where
                        source_system_ref = mq_content_rec.mq_code
                    and master_wf_id = l_wf_id;

            exception
                when others then
                    l_new_master_id := null;
            end;

            l_revision := gom_current_prec_revision(l_new_master_id);

                        --insert into term_x_collection
            halo_db_logger.write_log('MQ', 'HALO', null, 'MQ_IMPORT_JSON', 1,
                                     'DATA INSERTING FOR MQ INTO TERM_LEVEL_X_COLLECTION : ' || mq_content_rec.mq_code);

            insert into term_level_x_collection (
                collection_id,
                collection_revision,
                mq,
                code,
                term_name,
                term_level,
                scope,
                meddra_version,
                selection_type,
                language_code
            ) values ( l_new_master_id,
                       l_revision,
                       mq_content_rec.mq_code,
                       mq_content_rec.term_code,
                       mq_content_rec.term_name,
                       mq_content_rec.term_level,
                       decode(
                           lower(mq_content_rec.term_scope),
                           'broad',
                           1,
                           'narrow',
                           2
                       ),
                       l_meddra_version,
                       mq_content_rec.selection_type,
                       mq_content_rec.language_code );

            log_info('MQ_DATA_INSERT', 'DATA INSERTED SUCCESSFULLY INTO TERM_LEVEL_X_COLLECTION');
        end loop;

        commit;
        v_json_response := l_json_response;
        begin
            select
                source_system_ref
            into l_mq_code
            from
                gom_process_master
            where
                master_id = l_new_master_id;

        exception
            when others then
                l_mq_code := null;
        end;

        log_info('MQ_DATA_INSERT', 'l_mq_code' || l_mq_code);
        update mq_message mm
        set
            master_id = l_new_master_id,
            mq_code = l_mq_code,
            content_response = v_json_response,
            revision = l_revision
        where
            mq_message_id = v_msg_pk;

        commit;
    exception
        when others then
            halo_db_logger.write_log('MQ',
                                     'HALO',
                                     null,
                                     'MQ_IMPORT_JSON',
                                     4,
                                     'ERROR: '
                                     || substr(sqlerrm, 1, 4000));

            v_json_response := '{"STATUS": "ERROR", "ERROR_MESSAGE": "'
                               || substr(sqlerrm, 1, 4000)
                               || '"}';
            update mq_message
            set
                content_response = v_json_response
            where
                mq_message_id = v_msg_pk;

    end mq_data_insert;

end mq_import_json;
/

