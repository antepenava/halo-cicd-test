-- liquibase formatted sql
-- changeset HALODB:1764329713785 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_substance_name_misspelling.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_substance_name_misspelling.sql:null:80629731a924dbdd6389d3d5b76bf05ff5e27558:create

create table halodb.mpd_substance_name_misspelling (
    mpd_substance_name_misspelling_id number default halo.seq_mpd_substance_name_misspelling_pk.nextval not null enable,
    misspelling_name                  varchar2(1500 char),
    owner_org_id                      number,
    created_date                      timestamp(6) default current_timestamp not null enable,
    created_by                        varchar2(60 char),
    nullified_date                    timestamp(6),
    nullified_by                      varchar2(60 char),
    sender_local_code                 varchar2(60 char),
    updated_date                      timestamp(6),
    updated_by                        varchar2(60 char),
    standard_name                     varchar2(1500 char),
    mpd_st_source_id                  number,
    last_modified_date                timestamp(6) default current_timestamp not null enable,
    entity_id                         number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mpd_substance_name_misspelling on
    halodb.mpd_substance_name_misspelling (
        mpd_substance_name_misspelling_id
    );

alter table halodb.mpd_substance_name_misspelling
    add constraint ak_mpd_substance_name_misspelling
        unique ( misspelling_name,
                 mpd_st_source_id,
                 nullified_date )
            using index enable;

alter table halodb.mpd_substance_name_misspelling
    add constraint pk_mpd_substance_name_misspelling
        primary key ( mpd_substance_name_misspelling_id )
            using index halodb.pk_mpd_substance_name_misspelling enable;

