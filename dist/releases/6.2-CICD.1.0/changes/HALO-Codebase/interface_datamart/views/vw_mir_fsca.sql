-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329984547 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_fsca.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_fsca.sql:null:6cc2303b94858fa4590c011cb4eaa25b221b5c2a:create

create or replace force editionable view interface_datamart.vw_mir_fsca (
    mir_fsca_id,
    master_id,
    revision,
    att_fsn_english_flag,
    att_fsn_english_flag_decode,
    att_fsn_nat_flag,
    att_fsn_nat_flag_decode,
    att_fsn_other_flag,
    att_fsn_other_flag_decode,
    att_fsn_other_text,
    att_status,
    description,
    progress,
    background,
    created_date,
    advice,
    time_schedule,
    comments,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_fsca_id,
        src.master_id,
        src.revision,
        src.att_fsn_english_flag,
        (
            select
                yesno_type_name
            from
                halodb.vw_lk_mir_yesno_type lk_flg
            where
                src.att_fsn_english_flag = lk_flg.yesno_type_id
        )         as att_fsn_english_flag_decode,
        src.att_fsn_nat_flag,
        (
            select
                yesno_type_name
            from
                halodb.vw_lk_mir_yesno_type lk_flg
            where
                src.att_fsn_nat_flag = lk_flg.yesno_type_id
        )         as att_fsn_nat_flag_decode,
        src.att_fsn_other_flag,
        (
            select
                yesno_type_name
            from
                halodb.vw_lk_mir_yesno_type lk_flg
            where
                src.att_fsn_other_flag = lk_flg.yesno_type_id
        )         as att_fsn_other_flag_decode,
        src.att_fsn_other_text,
        src.att_status,
        src.description,
        src.progress,
        src.background,
        src.created_date,
        src.advice,
        src.time_schedule,
        src.comments,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_fsca src;

