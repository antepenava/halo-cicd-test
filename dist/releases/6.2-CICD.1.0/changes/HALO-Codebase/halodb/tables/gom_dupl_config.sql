-- liquibase formatted sql
-- changeset HALODB:1764329649435 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_dupl_config.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_dupl_config.sql:null:aa09aa52a6dc71d1ecdb9e9d7c3fe556344ae27a:create

create table halodb.gom_dupl_config (
    lv_id            number,
    lv_refid         number,
    lv_numval1       number,
    lv_numval2       number,
    lv_numval3       number,
    lv_charval1      varchar2(255 byte),
    lv_charval2      varchar2(255 byte),
    lv_charval3      varchar2(255 byte),
    lv_charval4      varchar2(255 byte),
    lv_charval5      varchar2(255 byte),
    count            number,
    entity_id        number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    lv_language_code varchar2(50 byte)
);

