create or replace force editionable view halodb.vw_lk_mir_initial_reporter_role (
    initial_reporter_role_id,
    initial_reporter_role_name,
    last_modified
) as
    select
        lv_numval1                         as initial_reporter_role_id,
        lv_charval1                        as initial_reporter_role_name,
        nvl(lv_lastchanged, lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 186
        and lk.entity_id = 1;


-- sqlcl_snapshot {"hash":"daaafe819a13b60c481b230143143dc979b4752d","type":"VIEW","name":"VW_LK_MIR_INITIAL_REPORTER_ROLE","schemaName":"HALODB","sxml":""}