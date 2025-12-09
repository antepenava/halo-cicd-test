-- liquibase formatted sql
-- changeset HALODB:1764329643305 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_agreement_x_org.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_agreement_x_org.sql:null:66eca12cfa2f741bc13dd7eb2fcd2452adf977df:create

create table halodb.gom_agreement_x_org (
    axo_id              number default halo.gom_agreement_x_org_seq.nextval,
    agreement_master_id number,
    agreement_revision  number,
    orgentity_id        number,
    relation            varchar2(100 char),
    last_modified_date  timestamp(6) default current_timestamp,
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.gom_agreement_x_org_pk on
    halodb.gom_agreement_x_org (
        axo_id
    );

alter table halodb.gom_agreement_x_org
    add constraint gom_agreement_x_org_pk
        primary key ( axo_id )
            using index halodb.gom_agreement_x_org_pk enable;

