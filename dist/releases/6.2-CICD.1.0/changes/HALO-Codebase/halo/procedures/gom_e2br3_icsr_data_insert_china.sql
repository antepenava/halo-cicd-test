-- liquibase formatted sql
-- changeset HALO:1764246479948 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_e2br3_icsr_data_insert_china.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_e2br3_icsr_data_insert_china.sql:null:57f69bda88f31988dab27cd413d36da88037ca63:create

create or replace procedure halo.gom_e2br3_icsr_data_insert_china (
    p_master_id in number,
    p_revision  number,
    p_dml_type  in varchar2
) is  
/*****************************************************************************************************
--  File Name            : GOM_E2BR3_ICSR_DATA_INSERT_CHINA.sql  
--  Purpose              : call GOM_E2BR3_ICSR_DATA_INSERT_CHINA procedure with required parameters to update CHINA 
                           fields from previous revision data to existing case latest revision   
--  Input                : Master_ID, Revision and DML_type = Update  
--  Changes              : 08-05-2022, Peter Stroyer Pallesen HALO 4.01, Added preservation of new causality results if not blank (NVL). Added preservation of EDQM codes.
**********************************************************************************************************/
    errorstring varchar2(4000);
begin
    if p_revision > 1 then
        for cur_c in (
            select
                c_1_cn_1,
                c_1_cn_2,
                c_1_cn_3
            from
                gom_e2br3_c
            where
                    revision = p_revision - 1
                and master_id = p_master_id
        ) loop
            update gom_e2br3_c
            set
                c_1_cn_1 = cur_c.c_1_cn_1,
                c_1_cn_2 = cur_c.c_1_cn_2,
                c_1_cn_3 = cur_c.c_1_cn_3
            where
                    revision = p_revision
                and master_id = p_master_id;

        end loop;

        for cur_gk in (
            select
                g_k_2_2_cn,
                g_k_cn_1,
                g_k_cn_2,
                g_k_cn_3,
                g_k_cn_4,
                seq_num
            from
                gom_e2br3_g_k
            where
                    revision = p_revision - 1
                and master_id = p_master_id
        ) loop
            update gom_e2br3_g_k
            set
                g_k_2_2_cn = cur_gk.g_k_2_2_cn,
                g_k_cn_1 = cur_gk.g_k_cn_1,
                g_k_cn_2 = cur_gk.g_k_cn_2,
                g_k_cn_3 = cur_gk.g_k_cn_3,
                g_k_cn_4 = cur_gk.g_k_cn_4
            where
                    revision = p_revision
                and master_id = p_master_id
                and seq_num = cur_gk.seq_num;

        end loop;

        for cur_gk9i in (
            select
                g_k_9_i_2_r_cn_1,
                g_k_9_i_2_r_cn_2,
                g_k_9_i_cn_1,
                g_k_9_i_cn_2,
                e.seq_num  event_seq_num,
                gk.seq_num prod_seq_num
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
         -- Only update causality, if we cannot auto-calculate
            update gom_e2br3_g_k_9_i
            set
                g_k_9_i_2_r_cn_1 = nvl(gom_e2br3_g_k_9_i.g_k_9_i_2_r_cn_1, cur_gk9i.g_k_9_i_2_r_cn_1),
                g_k_9_i_2_r_cn_2 = nvl(gom_e2br3_g_k_9_i.g_k_9_i_2_r_cn_2, cur_gk9i.g_k_9_i_2_r_cn_2),
                g_k_9_i_cn_1 = nvl(gom_e2br3_g_k_9_i.g_k_9_i_cn_1, cur_gk9i.g_k_9_i_cn_1),
                g_k_9_i_cn_2 = nvl(gom_e2br3_g_k_9_i.g_k_9_i_cn_2, cur_gk9i.g_k_9_i_cn_2)
            where
                    revision = p_revision
                and master_id = p_master_id
                and product_id = (
                    select
                        id
                    from
                        gom_e2br3_g_k
                    where
                            seq_num = cur_gk9i.prod_seq_num
                        and master_id = p_master_id
                        and revision = p_revision
                )
                and event_id = (
                    select
                        id
                    from
                        gom_e2br3_e
                    where
                            seq_num = cur_gk9i.event_seq_num
                        and master_id = p_master_id
                        and revision = p_revision
                );

        end loop;

        for cur_gk4r in (
            select
                g_k_4_r_cn_1,
                g_k_4_r_9_1_codelist,
                g_k_4_r_10_1_codelist,
                g_k_4_r_11_1_codelist,
                seq_num
            from
                gom_e2br3_g_k_4_r
            where
                    revision = p_revision - 1
                and master_id = p_master_id
        ) loop
            update gom_e2br3_g_k_4_r
            set
                g_k_4_r_cn_1 = cur_gk4r.g_k_4_r_cn_1,
                g_k_4_r_9_1_codelist = nvl(g_k_4_r_9_1_codelist, cur_gk4r.g_k_4_r_9_1_codelist),
                g_k_4_r_10_1_codelist = nvl(g_k_4_r_10_1_codelist, cur_gk4r.g_k_4_r_10_1_codelist),
                g_k_4_r_11_1_codelist = nvl(g_k_4_r_11_1_codelist, cur_gk4r.g_k_4_r_11_1_codelist)
            where
                    revision = p_revision
                and master_id = p_master_id
                and seq_num = cur_gk4r.seq_num;

        end loop;

        for cur_d in (
            select
                d_cn_1,
                d_cn_2,
                d_cn_3,
                d_cn_5,
                d_cn_6
            from
                gom_e2br3_d
            where
                    revision = p_revision - 1
                and master_id = p_master_id
        ) loop
            update gom_e2br3_d
            set
                d_cn_1 = cur_d.d_cn_1,
                d_cn_2 = cur_d.d_cn_2,
                d_cn_3 = cur_d.d_cn_3,
                d_cn_5 = cur_d.d_cn_5,
                d_cn_6 = cur_d.d_cn_6
            where
                    revision = p_revision
                and master_id = p_master_id;

        end loop;

        for cur_h5 in (
            select
                h_5_r_1a_narrative,
                h_5_r_1a_sender_comment,
                h_5_r_1a_reporter_comment
            from
                gom_e2br3_h_5_r
            where
                    revision = p_revision - 1
                and master_id = p_master_id
                and h_5_r_1b = 'ZH'
        ) loop
            update gom_e2br3_h_5_r
            set
                h_5_r_1a_narrative = cur_h5.h_5_r_1a_narrative,
                h_5_r_1a_sender_comment = cur_h5.h_5_r_1a_sender_comment,
                h_5_r_1a_reporter_comment = cur_h5.h_5_r_1a_reporter_comment
            where
                    revision = p_revision
                and master_id = p_master_id;

        end loop;

    end if;
exception
    when others then
        errorstring := substr(sqlerrm, 1, 1000);
        gom_e2br3_proc_icsr_json_import_log('ERROR', 'GOM_E2BR3_ICSR_DATA_INSERT_CHINA', errorstring, 'NA');
end;
/

