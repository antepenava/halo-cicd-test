-- liquibase formatted sql
-- changeset HALODB:1764329685955 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\map_icsr_substance_term.sql
-- sqlcl_snapshot src/database/halodb/tables/map_icsr_substance_term.sql:null:16407bdc3b33ca87222e666d8f751ef3c665d9e0:create

create table halodb.map_icsr_substance_term (
    map_icsr_substance_term_id number default halo.seq_map_icsr_substance_term_pk.nextval,
    reported_substance_name    varchar2(1500 char),
    reported_subid             varchar2(60 char),
    mpd_substance_id           number,
    stage_coded                number,
    created_date               timestamp(6) default current_timestamp,
    modified_date              timestamp(6),
    count_instances            number,
    count_icsrs                number,
    first_reported             date,
    mig_coded_level            varchar2(5 char),
    origin                     varchar2(60 char),
    mig_coded_code             varchar2(60 char),
    top_suggestion             varchar2(1500 char),
    simhash                    number,
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    )
);

create unique index halodb.idx_map_icsr_substance_term_pk on
    halodb.map_icsr_substance_term (
        map_icsr_substance_term_id
    );

alter table halodb.map_icsr_substance_term
    add constraint map_icsr_substance_term_pk
        primary key ( map_icsr_substance_term_id )
            using index halodb.idx_map_icsr_substance_term_pk enable;

