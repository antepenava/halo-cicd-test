-- liquibase formatted sql
-- changeset HALO:1764246453852 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\case_insert_keywords.sql
-- sqlcl_snapshot src/database/halo/procedures/case_insert_keywords.sql:null:1c49b4cf5e267b967ebfec7714d4f7dec9fd9dfe:create

create or replace procedure halo.case_insert_keywords (
    l_json_text in clob,
    p_out_resp  out clob
) as
    -- Define types for collections
    type t_case_num_rec is
        table of varchar2(2000) index by pls_integer;
    type t_case_category_rec is
        table of varchar2(2000) index by pls_integer;
    type t_action_rec is
        table of varchar2(2000) index by pls_integer;
    type t_master_id_rec is
        table of varchar2(2000) index by pls_integer;

    -- Define a type to store response details for each case
    type t_response is record (
            case_num    varchar2(2000),
            status_code varchar2(10),
            message     varchar2(4000)
    );
    type t_response_tbl is
        table of t_response index by pls_integer;

    -- Declare necessary collections
    t_case_nums       t_case_num_rec;
    t_case_categories t_case_category_rec;
    t_actions         t_action_rec;
    l_master_ids      t_master_id_rec;
    t_responses       t_response_tbl;
    l_exists          number;
    l_total_cases     number := 0;
    l_processed_cases number := 0;
    l_response        clob; -- To build the final response JSON
begin
    halo_db_logger.write_log('KEYWORD', 'HALO', null, 'CASE_INSERT_KEYWORDS', 1,
                             'ENTERING INTO THE JSON PARSING');

    -- Fetch the total number of cases
    select
        count(*)
    into l_total_cases
    from
        json_table ( l_json_text, '$.cases[*]'
            columns (
                case_num path '$.CASE_NUM'
            )
        );

    -- Collect case records into PL/SQL tables
    select
        case_rec.case_num,
        case_rec.case_category,
        case_rec.action
    bulk collect
    into
        t_case_nums,
        t_case_categories,
        t_actions
    from
            json_table ( l_json_text, '$.cases[*]'
                columns (
                    case_num path '$.CASE_NUM',
                    nested path '$.CASE_DETAILS[*]'
                        columns (
                            case_category path '$.CASE_CATEGORY',
                            action path '$.ACTION'
                        )
                )
            )
        case_rec;

    -- Process each case
    for i in 1..t_case_nums.count loop
        begin
            -- Fetch master_id for case_num
            select
                master_id
            into
                l_master_ids
            (i)
            from
                gom_process_master
            where
                    source_system_ref = t_case_nums(i)
                and rownum = 1
                and current_revision = 1
                and nvl(master_deactivated, 0) = 0;

        exception
            when no_data_found then
                -- Log the skipped case and continue with the next one
                halo_db_logger.write_log('KEYWORD',
                                         'HALO',
                                         null,
                                         'CASE_INSERT_KEYWORDS',
                                         4,
                                         'No master_id found for case_num: ' || t_case_nums(i));

                -- Store the response for this case as failed
                t_responses(i).case_num := t_case_nums(i);
                t_responses(i).status_code := '0';
                t_responses(i).message := 'Master ID not found';
                continue; -- Skip to the next case
        end;

        -- Perform actions if master_id is found
        if l_master_ids(i) is not null then
            halo_db_logger.write_log('KEYWORD', 'HALO', null, 'CASE_INSERT_KEYWORDS', 1,
                                     'PERFORMING ACTION ON GOM_PROCESS_MASTER_X_KEYWORDS');

            -- Check and perform action (add or delete)
            if lower(t_actions(i)) = 'add' then
                select
                    count(*)
                into l_exists
                from
                    gom_process_master_x_keywords
                where
                        master_id = l_master_ids(i)
                    and lower(keyword) = lower(t_case_categories(i));

                if l_exists = 0 then
                    insert into gom_process_master_x_keywords (
                        master_id,
                        keyword,
                        context,
                        modified_by
                    ) values ( l_master_ids(i),
                               t_case_categories(i),
                               'TAG',
                               'SYSTEM' );

                    halo_db_logger.write_log('KEYWORD',
                                             'HALO',
                                             null,
                                             'CASE_INSERT_KEYWORDS',
                                             1,
                                             'INSERTING KEYWORDS INTO GOM_PROCESS_MASTER_X_KEYWORDS for master_id: ' || l_master_ids(
                                             i));

                end if;

            else  -- Case for deletion
                select
                    count(*)
                into l_exists
                from
                    gom_process_master_x_keywords
                where
                        master_id = l_master_ids(i)
                    and lower(keyword) = lower(t_case_categories(i));

                if l_exists > 0 then
                    delete from gom_process_master_x_keywords
                    where
                            master_id = l_master_ids(i)
                        and lower(keyword) = lower(t_case_categories(i));

                    halo_db_logger.write_log('KEYWORD',
                                             'HALO',
                                             null,
                                             'CASE_INSERT_KEYWORDS',
                                             1,
                                             'DELETING KEYWORDS FROM GOM_PROCESS_MASTER_X_KEYWORDS for master_id: ' || l_master_ids(i
                                             ));

                end if;

            end if;

            -- Commit changes for the case
            commit;

            -- Store the response for this case as success
            t_responses(i).case_num := t_case_nums(i);
            t_responses(i).status_code := '1';
            t_responses(i).message := 'Tag Keywords successfully inserted/deleted';
        end if;

    end loop;

    -- Build the final response JSON after processing all cases
    l_response := '{ "cases": [ ';
    for i in 1..t_responses.count loop
        l_response := l_response
                      || '{ "CASE_NUM": "'
                      || t_responses(i).case_num
                      || '", "statusCode": "'
                      || t_responses(i).status_code
                      || '", "Message": "'
                      || t_responses(i).message
                      || '" }';

        if i < t_responses.count then
            l_response := l_response || ', '; -- Add a comma for all but the last entry
        end if;
    end loop;

    l_response := l_response || ' ] }';

    -- Set the final output response
    p_out_resp := l_response;

--    DBMS_OUTPUT.PUT_LINE(p_out_resp);

    -- Log final completion
    halo_db_logger.write_log('KEYWORD', 'HALO', null, 'CASE_INSERT_KEYWORDS', 1,
                             'PROCESSING COMPLETED FOR ALL CASES');
exception
    when others then
        p_out_resp := '{"statusCode":"0", "Message":"An error occurred: '
                      || sqlerrm
                      || '"}';
        halo_db_logger.write_log('KEYWORD', 'HALO', null, 'CASE_INSERT_KEYWORDS', 4,
                                 'Error during processing: ' || sqlerrm);

end case_insert_keywords;
/

