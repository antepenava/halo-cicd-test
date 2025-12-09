-- liquibase formatted sql
-- changeset HALODB:1764329682347 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\idap_master_extract.sql
-- sqlcl_snapshot src/database/halodb/tables/idap_master_extract.sql:null:2659646260c640013137dfb09c2403104481e7d8:create

create table halodb.idap_master_extract (
    instance_id     number not null enable,
    master_id       number not null enable,
    revision        number not null enable,
    master_title    varchar2(255 char),
    start_timestamp timestamp(6),
    end_timestamp   timestamp(6),
    run_status      varchar2(15 char) not null enable,
    batch_zip       blob,
    error_message   clob,
    batch_filename  varchar2(256 char),
    entity_id       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_idap_master_extract on
    halodb.idap_master_extract (
        instance_id
    );

alter table halodb.idap_master_extract
    add constraint pk_idap_master_extract
        primary key ( instance_id )
            using index halodb.pk_idap_master_extract enable;

