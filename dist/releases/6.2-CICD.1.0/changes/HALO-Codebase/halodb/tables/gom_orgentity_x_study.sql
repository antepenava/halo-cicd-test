-- liquibase formatted sql
-- changeset HALODB:1764329665782 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_orgentity_x_study.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_orgentity_x_study.sql:null:59b466e268b14b5a729d6a844ec885d724e9047d:create

create table halodb.gom_orgentity_x_study (
    oxs_id             number default halo.gom_orgentity_x_study_seq.nextval,
    oxs_orgentityid    number,
    oxs_studyid        number,
    org_revision       number default 1 not null enable,
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.gom_orgentity_x_study_pk on
    halodb.gom_orgentity_x_study (
        oxs_id
    );

alter table halodb.gom_orgentity_x_study
    add constraint gom_orgentity_x_study_pk
        primary key ( oxs_id )
            using index halodb.gom_orgentity_x_study_pk enable;

