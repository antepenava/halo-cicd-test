-- liquibase formatted sql
-- changeset HALODB:1764329663766 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_master_metadata.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_master_metadata.sql:null:d4f415e510f3a0633d8069cf0337cde28d82345b:create

create table halodb.gom_master_metadata (
    id                         number default halo.gom_master_metadata_seq.nextval not null enable,
    master_id                  number,
    create_time                timestamp(6) default current_timestamp,
    dataelement_id             number,
    dataelement_name           varchar2(255 char),
    score                      number,
    score_type                 number,
    verified_state             number,
    verified_by_user           varchar2(500 char),
    reason_description         clob,
    reason_id                  number,
    master_revision            number,
    verified_lastchanged_time  timestamp(6),
    seq1                       number,
    seq2                       number,
    confidence_score           number,
    dataelement_value_override varchar2(4000 char),
    parent_id                  number,
    halo_pk_id                 number,
    halo_parent_pk_id          number,
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date         timestamp(6) generated always as ( greatest(
        nvl(create_time, verified_lastchanged_time),
        nvl(verified_lastchanged_time, create_time)
    ) ) virtual,
    dataelement_value          clob,
    seq3                       number
);

create unique index halodb.idx_gom_master_metadata_pk on
    halodb.gom_master_metadata (
        id
    );

alter table halodb.gom_master_metadata
    add constraint cns_gom_master_metadata_id unique ( id )
        using index halodb.idx_gom_master_metadata_pk enable;

alter table halodb.gom_master_metadata
    add constraint gom_master_metadata_id_nn check ( id is not null ) enable;

alter table halodb.gom_master_metadata
    add constraint gom_master_metadata_master_id_nn check ( master_id is not null ) enable;

