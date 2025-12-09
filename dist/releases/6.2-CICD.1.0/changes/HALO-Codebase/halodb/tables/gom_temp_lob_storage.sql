-- liquibase formatted sql
-- changeset HALODB:1764329672330 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_temp_lob_storage.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_temp_lob_storage.sql:null:111ad3025f92dad262bf36ada63d70eb81f1adfc:create

create table halodb.gom_temp_lob_storage (
    id         number default halo.gom_temp_lob_storage_seq.nextval,
    created    timestamp(6) default current_timestamp,
    blobobj    blob,
    filename   varchar2(500 char),
    created_by varchar2(255 char),
    clobobj    clob,
    entity_id  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.gom_temp_blob_storage_pk on
    halodb.gom_temp_lob_storage (
        id
    );

alter table halodb.gom_temp_lob_storage
    add constraint gom_temp_blob_storage_pk
        primary key ( id )
            using index halodb.gom_temp_blob_storage_pk enable;

alter table halodb.gom_temp_lob_storage
    add constraint gom_temp_lob_storage_id_nn check ( id is not null ) enable;

