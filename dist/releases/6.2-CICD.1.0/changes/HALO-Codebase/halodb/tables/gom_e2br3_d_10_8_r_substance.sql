-- liquibase formatted sql
-- changeset HALODB:1764329654390 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_d_10_8_r_substance.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_d_10_8_r_substance.sql:null:19c452d150132731a2899cef4238cccefdff4d09:create

create table halodb.gom_e2br3_d_10_8_r_substance (
    id                         number default halo.seq_gom_e2br3_d_10_8_r_substance_pk.nextval not null enable,
    gom_e2br3_d_10_8_r_id      number
        constraint gom_e2br3_d_10_8_r_substance_fk_nn not null enable,
    master_id                  number,
    revision                   number,
    seq_num                    number,
    subid                      varchar2(50 char),
    subid_version              number,
    subid_target_override      varchar2(2000 char),
    substance_name             varchar2(250 char),
    substance_name_override    varchar2(2000 char),
    substance_strength_value   number(12, 2),
    substance_strength_unit    varchar2(50 char),
    whodrug_id                 varchar2(255 char),
    whodrug_version            varchar2(255 char),
    map_icsr_substance_term_id number,
    migration_substance_term   varchar2(2000 char),
    migration_substance_type   varchar2(1 char),
    migration_substance_code   varchar2(60 char),
    last_modified_date         timestamp(6) default current_timestamp not null enable,
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    substance_name_local       varchar2(250 char)
);

create unique index halodb.idx_gom_e2br3_d_10_8_r_substance_pk on
    halodb.gom_e2br3_d_10_8_r_substance (
        id
    );

alter table halodb.gom_e2br3_d_10_8_r_substance
    add constraint adr_parent_past_drug_substance_pk
        primary key ( id )
            using index halodb.idx_gom_e2br3_d_10_8_r_substance_pk enable;

alter table halodb.gom_e2br3_d_10_8_r_substance
    add constraint cns_gom_e2br3_d_10_8_r_substance_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_d_10_8_r_substance
    add constraint cns_gom_e2br3_d_10_8_r_substance_revision_nn check ( revision is not null ) enable;

