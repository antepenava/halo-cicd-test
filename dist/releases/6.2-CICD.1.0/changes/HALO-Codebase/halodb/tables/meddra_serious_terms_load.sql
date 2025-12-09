-- liquibase formatted sql
-- changeset HALODB:1764329693003 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_serious_terms_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_serious_terms_load.sql:null:18160e1df74b2af1edd84503a7491dcc0d4afd30:create

create table halodb.meddra_serious_terms_load (
    term               varchar2(2000 char) not null enable,
    term_level         number,
    language_code      varchar2(5 char),
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

