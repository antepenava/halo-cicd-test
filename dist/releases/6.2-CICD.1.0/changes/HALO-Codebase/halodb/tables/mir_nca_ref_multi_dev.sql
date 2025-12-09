-- liquibase formatted sql
-- changeset HALODB:1764329701498 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_nca_ref_multi_dev.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_nca_ref_multi_dev.sql:null:957cf932fd5949b753811841bf090c61c3855f9f:create

create table halodb.mir_nca_ref_multi_dev (
    mir_nca_ref_multi_dev_id number default halo.seq_mir_nca_ref_multi_dev_pk.nextval not null enable,
    mir_admin_info_id        number not null enable,
    nca_ref_multi_dev_value  varchar2(50 char),
    last_modified_date       timestamp(6) default current_timestamp not null enable,
    entity_id                number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_nca_ref_multi_dev on
    halodb.mir_nca_ref_multi_dev (
        mir_nca_ref_multi_dev_id
    );

alter table halodb.mir_nca_ref_multi_dev
    add constraint pk_mir_nca_ref_multi_dev
        primary key ( mir_nca_ref_multi_dev_id )
            using index halodb.pk_mir_nca_ref_multi_dev enable;

