-- liquibase formatted sql
-- changeset HALODB:1764329656970 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_e_x_references.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_e_x_references.sql:null:36e23df5e6828f401c25ffc2897e6d5ec64a1d18:create

create table halodb.gom_e2br3_e_x_references (
    gom_e2br3_e_x_references_id number default halo.seq_gom_e2br3_e_x_refs_pk.nextval not null enable,
    master_id                   number not null enable,
    revision                    number not null enable,
    ref_type                    number not null enable,
    ref_value                   varchar2(50 char),
    last_modified_date          timestamp(6) default current_timestamp not null enable,
    entity_id                   number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

alter table halodb.gom_e2br3_e_x_references
    add constraint pk_gom_e2br3_e_x_references_id primary key ( gom_e2br3_e_x_references_id )
        using index enable;

