-- liquibase formatted sql
-- changeset HALODB:1764329709302 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_pi_misspelling.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_pi_misspelling.sql:null:4e04386acce2cb86ec4b5bb22dd326fe9e2f9420:create

create table halodb.mpd_pi_misspelling (
    misspelling_name      varchar2(1500 char) not null enable,
    owner_org_id          number,
    created_date          timestamp(6) default current_timestamp not null enable,
    created_by            varchar2(60 char),
    nullified_date        timestamp(6),
    nullified_by          varchar2(60 char),
    sender_local_code     varchar2(60 char),
    mpd_pi_misspelling_id number default halo.seq_mpd_pi_misspelling_pk.nextval not null enable,
    mpd_st_source_id      number,
    standard_name         varchar2(1500 char) not null enable,
    last_modified_date    timestamp(6) default current_timestamp not null enable,
    updated_date          timestamp(6),
    updated_by            varchar2(60 char),
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mpd_pi_misspelling on
    halodb.mpd_pi_misspelling (
        mpd_pi_misspelling_id
    );

alter table halodb.mpd_pi_misspelling
    add constraint ak_mpd_pi_misspelling
        unique ( mpd_st_source_id,
                 misspelling_name,
                 nullified_date )
            using index enable;

alter table halodb.mpd_pi_misspelling
    add constraint pk_mpd_pi_misspelling
        primary key ( mpd_pi_misspelling_id )
            using index halodb.pk_mpd_pi_misspelling enable;

