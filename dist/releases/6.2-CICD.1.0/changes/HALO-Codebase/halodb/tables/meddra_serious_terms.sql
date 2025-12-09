-- liquibase formatted sql
-- changeset HALODB:1764329692951 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_serious_terms.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_serious_terms.sql:null:55c8f6fc11fd94983adb9edce172bdd4c4d960de:create

create table halodb.meddra_serious_terms (
    term                    varchar2(1500 char) not null enable,
    term_level              number,
    language_code           varchar2(5 char),
    last_modified_date      timestamp(6) default current_timestamp not null enable,
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    comment_serious_terms   varchar2(1500 char),
    meddra_serious_terms_id number default halo.seq_meddra_serious_terms_pk.nextval not null enable
)
    parallel;

