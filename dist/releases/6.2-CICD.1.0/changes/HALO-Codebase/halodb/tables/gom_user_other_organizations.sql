-- liquibase formatted sql
-- changeset HALODB:1764329673661 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_user_other_organizations.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_user_other_organizations.sql:null:a80b53869a1e3b9f7649363e099b78f734977329:create

create table halodb.gom_user_other_organizations (
    id                 number default halo.gom_user_other_organizations_seq.nextval not null enable,
    user_id            number,
    orgentity_id       number,
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    readonly_ind       number default 0
)
    parallel;

