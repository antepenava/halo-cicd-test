-- liquibase formatted sql
-- changeset HALODB:1764329712255 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_st_pharm_form.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_st_pharm_form.sql:null:b15bb14ae7bd90bee51da902f3f23d1fc9d82c90:create

create table halodb.mpd_st_pharm_form (
    term_type_id            number,
    halo_code               varchar2(60 char) not null disable,
    pharm_form_name         varchar2(1500 char),
    version_date            timestamp(6),
    owner_org_id            number,
    comment_pharmform       varchar2(500 char),
    created_date            timestamp(6) default current_timestamp not null disable,
    created_by              varchar2(60 char),
    replaced_date           timestamp(6),
    nullified_date          timestamp(6),
    deprecated_flag         number,
    sender_local_code       varchar2(60 char),
    nullified_by            varchar2(60 char),
    mpd_st_pharm_form_id    number default halo.seq_mpd_st_pharm_form_pk.nextval not null disable,
    mpd_st_source_id        number,
    replaced_by             varchar2(60 char),
    parent_st_pharm_form_id number,
    last_modified_date      timestamp(6) default current_timestamp,
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null disable,
    api_modified_date       timestamp(6) generated always as ( greatest(created_date,
                                                                  nvl(nullified_date, created_date)) ) virtual,
    api_last_modified_date  timestamp(6) generated always as ( greatest(created_date,
                                                                       nvl(nullified_date, created_date),
                                                                       nvl(last_modified_date, created_date)) ) virtual
)
no inmemory
    parallel;

alter table halodb.mpd_st_pharm_form
    add constraint mpd_st_pharm_form_created_date_nn check ( created_date is not null ) disable;

