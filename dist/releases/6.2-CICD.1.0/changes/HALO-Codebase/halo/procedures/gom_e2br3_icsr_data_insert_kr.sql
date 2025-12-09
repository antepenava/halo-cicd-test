-- liquibase formatted sql
-- changeset HALO:1764246480154 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_e2br3_icsr_data_insert_kr.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_e2br3_icsr_data_insert_kr.sql:null:63293d8c1e875066a588beaa0091717429ec8293:create

create or replace procedure halo.gom_e2br3_icsr_data_insert_kr (
    p_master_id in number,
    p_revision  number,
    p_dml_type  in varchar2
) is  
/*****************************************************************************************************
--  File Name            : GOM_E2BR3_ICSR_DATA_INSERT_KR.sql  
--  Purpose              : call GOM_E2BR3_ICSR_DATA_INSERT_KR procedure with required parameters to update korean 
                           --fields from previous revision data to existing case latest revision   
--  Input                : Master_ID, Revision and DML_type= Update  
--  Created by           : Shobha Kashyap 
--                         V2 08-05-2022 PSP, removed inline commit (handled by overall procedure) 
--                         V3 03-06-2022 PSP, Updated to skip whodrug upversioning 
**********************************************************************************************************/
    errorstring varchar2(4000);
begin
    if upper(p_dml_type) = 'UPDATE' then
        goto update_block;
    end if;
    << update_block >> if p_revision > 1 then
        for cur_c in (
            select
                c_3_1_kr_1,
                c_5_4_kr_1
            from
                gom_e2br3_c
            where
                    revision = p_revision - 1
                and master_id = p_master_id
        ) loop
            update gom_e2br3_c
            set
                c_3_1_kr_1 = cur_c.c_3_1_kr_1,
                c_5_4_kr_1 = cur_c.c_5_4_kr_1
            where
                    revision = p_revision
                and master_id = p_master_id;

        end loop;

        for cur_c2r in (
            select
                c_2_r_4_kr_1,
                c_2_r_1_2,
                c_2_r_1_3,
                c_2_r_1_4,
                c_2_r_4,
                c_2_r_5
            from
                gom_e2br3_c_2_r
            where
                    revision = p_revision - 1
                and master_id = p_master_id
        ) loop
            update gom_e2br3_c_2_r
            set
                c_2_r_4_kr_1 = cur_c2r.c_2_r_4_kr_1
            where
                    revision = p_revision
                and master_id = p_master_id
                and upper(nvl(c_2_r_1_2, 'NULL')) = upper(nvl(cur_c2r.c_2_r_1_2, 'NULL'))
                and upper(nvl(c_2_r_1_3, 'NULL')) = upper(nvl(cur_c2r.c_2_r_1_3, 'NULL'))
                and upper(nvl(c_2_r_1_4, 'NULL')) = upper(nvl(cur_c2r.c_2_r_1_4, 'NULL'))
                and nvl(c_2_r_4, 0) = nvl(cur_c2r.c_2_r_4, 0)
                and nvl(c_2_r_5, 2) = nvl(cur_c2r.c_2_r_5, 2); -- since 1 is a value of the column NVL 2 is used
        end loop;

        for cur_g_k9i in (
            select
                gk9i.id         as gk9i_id,
                gk9i.g_k_9_i_2_r_2_kr_1,
                gk9i.g_k_9_i_2_r_3_kr_2,
                gk9i.g_k_9_i_2_r_3_kr_1,
                gk9i.product_id as gk9i_prod_id,
                gk9i.event_id,
                gk9i.g_k_9_i_2_r_1
            from
                     gom_e2br3_g_k_9_i gk9i
                join gom_e2br3_g_k gk on ( gk9i.master_id = gk.master_id
                                           and gk9i.revision = gk.revision
                                           and gk.id = gk9i.product_id )
                join gom_e2br3_e   e on ( gk9i.master_id = e.master_id
                                        and gk9i.revision = e.revision
                                        and e.id = gk9i.event_id )
            where
                    gk.master_id = p_master_id
                and gk.revision = p_revision - 1
        ) loop
            update gom_e2br3_g_k_9_i
            set
                g_k_9_i_2_r_2_kr_1 = cur_g_k9i.g_k_9_i_2_r_2_kr_1,
                g_k_9_i_2_r_3_kr_2 = cur_g_k9i.g_k_9_i_2_r_3_kr_2,
                g_k_9_i_2_r_3_kr_1 = cur_g_k9i.g_k_9_i_2_r_3_kr_1
            where
                    revision = p_revision
                and master_id = p_master_id
                and product_id = cur_g_k9i.gk9i_prod_id
                and event_id = cur_g_k9i.event_id;

        end loop;

    end if;

exception
    when others then
        errorstring := substr(sqlerrm, 1, 1000);
        gom_e2br3_proc_icsr_json_import_log('ERROR', 'GOM_E2BR3_ICSR_DATA_INSERT_KR', errorstring, 'NA');
end;
/

