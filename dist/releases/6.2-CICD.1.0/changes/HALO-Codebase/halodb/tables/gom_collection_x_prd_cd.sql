-- liquibase formatted sql
-- changeset HALODB:1764329645220 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_collection_x_prd_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_collection_x_prd_cd.sql:null:481e677816daf02e0e0abdc8b70fab8c08ffb5c5:create

create table halodb.gom_collection_x_prd_cd (
    gom_collection_x_prd_cd_id number default halo.seq_gom_collection_x_prd_cd_pk.nextval not null enable,
    gom_collection_x_prd_id    number not null enable,
    master_id                  number not null enable,
    revision                   number not null enable,
    whodd_c_old_version_id     number not null enable,
    whodd_c_new_version_id     number not null enable,
    scenario                   number,
    cd_type                    varchar2(1 char) not null enable,
    selection_type             varchar2(1 char) not null enable,
    selected_code              varchar2(100 char),
    parent_code                varchar2(100 char),
    field_name                 varchar2(100 char),
    old_value                  varchar2(4000 char),
    new_value                  varchar2(4000 char),
    change_comment             varchar2(100 char),
    last_modified_date         timestamp(6) default current_timestamp not null enable,
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    parent_code_type           varchar2(5 char),
    selected_code_type         varchar2(5 char),
    affected_code              varchar2(4000 char),
    affected_code_type         varchar2(5 char),
    selected_code_decode       varchar2(4000 char),
    parent_code_decode         varchar2(4000 char),
    affected_code_decode       varchar2(4000 char),
    old_value_decode           varchar2(4000 char),
    new_value_decode           varchar2(4000 char)
);

create unique index halodb.cns_gom_collection_x_prd_cd_pk on
    halodb.gom_collection_x_prd_cd (
        gom_collection_x_prd_cd_id
    );

alter table halodb.gom_collection_x_prd_cd
    add constraint cns_gom_collection_x_prd_cd_pk
        primary key ( gom_collection_x_prd_cd_id )
            using index halodb.cns_gom_collection_x_prd_cd_pk enable;

