-- liquibase formatted sql
-- changeset HALODB:1764329700798 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_mfr_ref_fsca.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_mfr_ref_fsca.sql:null:e74104bf0542d81aa03d7c87d93cecbb6b9b72d7:create

create table halodb.mir_mfr_ref_fsca (
    mir_mfr_ref_fsca_id number default halo.seq_mir_mfr_ref_fsca_pk.nextval not null enable,
    mir_admin_info_id   number not null enable,
    mfr_ref_fsca_value  varchar2(50 char) not null enable,
    last_modified_date  timestamp(6) default current_timestamp not null enable,
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_mfr_ref_fsca on
    halodb.mir_mfr_ref_fsca (
        mir_mfr_ref_fsca_id
    );

alter table halodb.mir_mfr_ref_fsca
    add constraint pk_mir_mfr_ref_fsca
        primary key ( mir_mfr_ref_fsca_id )
            using index halodb.pk_mir_mfr_ref_fsca enable;

