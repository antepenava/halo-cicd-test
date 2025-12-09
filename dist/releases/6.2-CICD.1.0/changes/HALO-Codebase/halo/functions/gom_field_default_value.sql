-- liquibase formatted sql
-- changeset HALO:1764243460925 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_field_default_value.sql
-- sqlcl_snapshot src/database/halo/functions/gom_field_default_value.sql:null:d772cc6d6b9b0fdd0a66f2f8404d9bdb2a96f469:create

create or replace function halo.gom_field_default_value (
    p_itemname  in varchar2,
    p_master_id in number default null
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Get the configured default value for the field / workflow
-- Input/Output:       return value to use as default
-- Changes:            1.0, 2023-05-21, https://insife.atlassian.net/browse/HLP-5077
-- 			           2.0, 2024-02-22, https://insife.atlassian.net/browse/HLP-8166
--					   3.0, 2024-04-25, HLP-8721 changed the logic to set default values
------------------------------------------------  
    l_result    varchar2(4000 char);
    l_wf_id     number;
    l_query     varchar2(4000 char);
    l_use_query varchar2(10);
begin
    halo_db_logger.write_log('Core', 'HALO', null, 'GOM_FIELD_DEFAULT_VALUE', 2,
                             'INFO: GOM_FIELD_DEFAULT_VALUE initiated with P_ITEMNAME: '
                             || p_itemname
                             || ', P_MASTER_ID: '
                             || p_master_id);

    if
        p_itemname is not null
        and p_master_id is not null
    then
        begin
            select
                master_wf_id
            into l_wf_id
            from
                gom_process_master
            where
                    master_id = p_master_id
                and current_revision = 1;

        exception
            when others then
                l_wf_id := null;
        end;

        begin
            select
                (
                    case
                        when lv_charval3 = '1' then
                            lv_charval4
                        else
                            lv_charval2
                    end
                ),
                lv_charval3
            into
                l_query,
                l_use_query
            from
                gom_lv
            where
                    lv_refid = 1003
                and lv_charval1 = p_itemname
                and ( lv_numval3 = l_wf_id
                      or lv_numval3 is null );

        exception
            when no_data_found then
                halo_db_logger.write_log('Core', 'HALO', null, 'GOM_FIELD_DEFAULT_VALUE', 2,
                                         'INFO: GOM_FIELD_DEFAULT_VALUE: No data found for MASTER_ID: '
                                         || p_master_id
                                         || ', P_ITEMNAME: '
                                         || p_itemname
                                         || ', l_wf_id: '
                                         || l_wf_id);

                return null;
        end;

        if l_use_query = 1 then
            halo_db_logger.write_log('Core', 'HALO', null, 'GOM_FIELD_DEFAULT_VALUE', 1,
                                     'INFO: GOM_FIELD_DEFAULT_VALUE executing query: ' || l_query);

            begin
                execute immediate l_query
                into l_result
                    using p_master_id;
            exception
                when no_data_found then
                    halo_db_logger.write_log('Core', 'HALO', null, 'GOM_FIELD_DEFAULT_VALUE', 4,
                                             'ERROR: GOM_FIELD_DEFAULT VALUE error during query:' || sqlerrm);

                    return null;
                when others then
                    halo_db_logger.write_log('Core', 'HALO', null, 'GOM_FIELD_DEFAULT_VALUE', 4,
                                             'ERROR: GOM_FIELD_DEFAULT VALUE error during query:' || sqlerrm);
            end;

            halo_db_logger.write_log('Core', 'HALO', null, 'GOM_FIELD_DEFAULT_VALUE', 2,
                                     'INFO: GOM_FIELD_DEFAULT_VALUE: MASTER_ID: '
                                     || p_master_id
                                     || ', P_ITEMNAME: '
                                     || p_itemname
                                     || ', l_result 1: '
                                     || l_result);

        else
            l_result := l_query;
            halo_db_logger.write_log('Core', 'HALO', null, 'GOM_FIELD_DEFAULT_VALUE', 2,
                                     'INFO: GOM_FIELD_DEFAULT_VALUE: MASTER_ID: '
                                     || p_master_id
                                     || ', P_ITEMNAME: '
                                     || p_itemname
                                     || ', l_result 2 '
                                     || l_result);

        end if;

    else
        select
            lv_charval2
        into l_result
        from
            gom_lv
        where
                lv_refid = 1003
            and lv_charval1 = p_itemname;

    end if;

    return l_result;
exception
    when others then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_FIELD_DEFAULT_VALUE', 4,
                                 'ERROR: GOM_FIELD_DEFAULT_VALUE: MASTER_ID: '
                                 || p_master_id
                                 || ', P_ITEMNAME: '
                                 || p_itemname
                                 || ' Error: '
                                 || sqlerrm);
end;
/

