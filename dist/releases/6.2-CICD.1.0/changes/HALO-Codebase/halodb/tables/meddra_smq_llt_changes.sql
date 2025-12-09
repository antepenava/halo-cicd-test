-- liquibase formatted sql
-- changeset HALODB:1764329693860 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_smq_llt_changes.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_smq_llt_changes.sql:null:3f5afcb97c70009e41792c7866b236f473715bee:create

create table halodb.meddra_smq_llt_changes (
    change_type               varchar2(50 byte),
    term_code                 number,
    term                      varchar2(255 byte),
    prev_smq_code             number,
    prev_smq                  varchar2(255 byte),
    smq_code                  number,
    smq                       varchar2(255 byte),
    prev_pt_code              number,
    prev_pt                   varchar2(255 byte),
    pt_code                   number,
    pt                        varchar2(255 byte),
    prev_level                varchar2(50 byte),
    "LEVEL"                   varchar2(50 byte),
    prev_status               varchar2(50 byte),
    status                    varchar2(50 byte),
    prev_scope                varchar2(50 byte),
    scope                     varchar2(50 byte),
    prev_category             varchar2(1 byte),
    category                  varchar2(1 byte),
    prev_weight               number,
    weight                    number,
    language_code             varchar2(5 char),
    meddra_version            number(8, 2),
    meddra_smq_llt_changes_id number default halo.seq_meddra_smq_llt_changes_pk.nextval not null enable,
    last_modified_date        timestamp(6) default current_timestamp,
    entity_id                 number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    )
);

