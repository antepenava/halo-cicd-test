-- liquibase formatted sql
-- changeset HALODB:1764329702178 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_pmcfpmpf_id.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_pmcfpmpf_id.sql:null:bc0e48a921fe0a8f6b812ff45aad826bd460839a:create

create table halodb.mir_pmcfpmpf_id (
    mir_pmcfpmpf_id_id number default halo.seq_mir_pmcfpmpf_id_pk.nextval not null enable,
    mir_admin_info_id  number not null enable,
    pmcfpmpfid_value   varchar2(50 char) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_pmcfpmpf_id on
    halodb.mir_pmcfpmpf_id (
        mir_pmcfpmpf_id_id
    );

alter table halodb.mir_pmcfpmpf_id
    add constraint pk_mir_pmcfpmpf_id
        primary key ( mir_pmcfpmpf_id_id )
            using index halodb.pk_mir_pmcfpmpf_id enable;

