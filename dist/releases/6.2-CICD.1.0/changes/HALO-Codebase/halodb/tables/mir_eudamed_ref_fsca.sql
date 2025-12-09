-- liquibase formatted sql
-- changeset HALODB:1764329699112 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_eudamed_ref_fsca.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_eudamed_ref_fsca.sql:null:7bd8e717b53c03d7158bfa66c8e2d5789934af80:create

create table halodb.mir_eudamed_ref_fsca (
    mir_eudamed_ref_fsca_id number default halo.seq_mir_eudamed_ref_fsca_pk.nextval not null enable,
    mir_admin_info_id       number not null enable,
    eudamed_ref_fsca_value  varchar2(50 char) not null enable,
    last_modified_date      timestamp(6) default current_timestamp not null enable,
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_eudamed_ref_fsca on
    halodb.mir_eudamed_ref_fsca (
        mir_eudamed_ref_fsca_id
    );

alter table halodb.mir_eudamed_ref_fsca
    add constraint pk_mir_eudamed_ref_fsca
        primary key ( mir_eudamed_ref_fsca_id )
            using index halodb.pk_mir_eudamed_ref_fsca enable;

