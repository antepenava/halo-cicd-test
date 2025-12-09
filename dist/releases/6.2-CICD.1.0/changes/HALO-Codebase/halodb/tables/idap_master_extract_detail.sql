-- liquibase formatted sql
-- changeset HALODB:1764329682486 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\idap_master_extract_detail.sql
-- sqlcl_snapshot src/database/halodb/tables/idap_master_extract_detail.sql:null:cfc650e29d7decb7b7d3f023ca807bea08cd1179:create

create table halodb.idap_master_extract_detail (
    instance_id               number not null enable,
    master_id                 number not null enable,
    revision                  number not null enable,
    substance_group_master_id number not null enable,
    substance_group_revision  number,
    substance_group_id        number not null enable,
    substance_group_name      varchar2(255 char),
    file_type                 varchar2(20 char) not null enable,
    middle_level              varchar2(10 char),
    low_level                 varchar2(10 char),
    file_name                 varchar2(256 char),
    file_content              blob,
    run_status                varchar2(15 char) not null enable,
    start_timestamp           timestamp(6),
    end_timestamp             timestamp(6),
    error_message             clob,
    entity_id                 number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_idap_master_extract_run_detail on
    halodb.idap_master_extract_detail (
        instance_id,
        substance_group_id,
        file_type
    );

alter table halodb.idap_master_extract_detail
    add constraint pk_idap_master_extract_run_detail
        primary key ( instance_id,
                      substance_group_id,
                      file_type )
            using index halodb.pk_idap_master_extract_run_detail enable;

