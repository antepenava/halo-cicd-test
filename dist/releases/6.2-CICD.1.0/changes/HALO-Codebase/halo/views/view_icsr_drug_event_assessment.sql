-- liquibase formatted sql
-- changeset HALO:1764329056152 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_icsr_drug_event_assessment.sql
-- sqlcl_snapshot src/database/halo/views/view_icsr_drug_event_assessment.sql:null:09c005d941312ea7e9f084d326c717d3b28b468a:create

create or replace force editionable view halo.view_icsr_drug_event_assessment (
    master_id,
    product_id,
    g_k_9_i_2_r_1,
    g_k_9_i_2_r_1_eu,
    g_k_9_i_2_r_2,
    g_k_9_i_2_r_3,
    g_k_9_i_2_r_3_eu,
    g_k_9_i_3_1a,
    g_k_9_i_3_1b,
    g_k_9_i_3_2a,
    g_k_9_i_3_2b,
    g_k_9_i_4,
    id,
    revision,
    event_id,
    e_i_1_1a,
    g_k_2_2,
    g_k_9_i_2_r_listedness
) as
    select
        rel.master_id,
        rel.product_id,
        rel.g_k_9_i_2_r_1,
        (
            case  
-- Spon 
                when g_k_9_i_2_r_1 = 'Company'
                     and nvl(c.c_5_4, 0) != 1 then
                    4
                when g_k_9_i_2_r_1 = 'Reporter'
                     and nvl(c.c_5_4, 0) != 1
                     and rep.c_2_r_4 = 5 then
                    6
                when g_k_9_i_2_r_1 = 'Reporter'
                     and nvl(c.c_5_4, 0) != 1
                     and rep.c_2_r_4 = 3 then
                    5
                when g_k_9_i_2_r_1 = 'Reporter'
                     and nvl(c.c_5_4, 0) != 1
                     and rep.c_2_r_4 = 2 then
                    5
                when g_k_9_i_2_r_1 = 'Reporter'
                     and nvl(c.c_5_4, 0) != 1
                     and rep.c_2_r_4 = 1 then
                    5 
-- Clin 
                when g_k_9_i_2_r_1 = 'Reporter'
                     and nvl(c.c_5_4, 0) = 1 then
                    1
                when g_k_9_i_2_r_1 = 'Company'
                     and nvl(c.c_5_4, 0) = 1 then
                    2
                else
                    (
                        select
                            to_number(lv_charval1)
                        from
                            gom_lv
                        where
                                lv_refid = 523
                            and lv_charval2 = g_k_9_i_2_r_1
                    )
            end
        )         g_k_9_i_2_r_1_eu,
        rel.g_k_9_i_2_r_2,
        rel.g_k_9_i_2_r_3,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 524
                and lv_charval2 = g_k_9_i_2_r_3
        )         g_k_9_i_2_r_3_eu,
        rel.g_k_9_i_3_1a,
        rel.g_k_9_i_3_1b,
        rel.g_k_9_i_3_2a,
        rel.g_k_9_i_3_2b,
        rel.g_k_9_i_4,
        rel.id,
        rel.revision,
        events.id event_id,
        events.e_i_1_1a,
        drugs.g_k_2_2,
        g_k_9_i_2_r_listedness
    from
             gom_e2br3_g_k_9_i rel
        join gom_e2br3_e     events on events.master_id = rel.master_id
                                   and events.revision = rel.revision
                                   and events.id = rel.event_id
        join gom_e2br3_g_k   drugs on drugs.master_id = rel.master_id
                                    and drugs.revision = rel.revision
                                    and drugs.id = rel.product_id
        join gom_e2br3_c     c on c.master_id = rel.master_id
                              and c.revision = rel.revision
        join gom_e2br3_c_2_r rep -- Primary reporter 
         on rep.master_id = rel.master_id
                                    and rep.revision = rel.revision;

