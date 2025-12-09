-- liquibase formatted sql
-- changeset HALODB:1764329701265 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_nca_ref_fsca.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_nca_ref_fsca.sql:null:6c1339d9cb31d1dbadfbf86c1187ba5ee0c4170c:create

create table halodb.mir_nca_ref_fsca (
    mir_nca_ref_fsca_id number default halo.seq_mir_nca_ref_fsca_pk.nextval not null enable,
    mir_admin_info_id   number not null enable,
    nca_ref_fsca_value  varchar2(50 char),
    last_modified_date  timestamp(6) default current_timestamp not null enable,
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_nca_ref_fsca on
    halodb.mir_nca_ref_fsca (
        mir_nca_ref_fsca_id
    );

alter table halodb.mir_nca_ref_fsca
    add constraint pk_mir_nca_ref_fsca
        primary key ( mir_nca_ref_fsca_id )
            using index halodb.pk_mir_nca_ref_fsca enable;

