-- liquibase formatted sql
-- changeset HALODB:1764329709642 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_sci_ing_grp.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_sci_ing_grp.sql:null:11d5aca841d52eb5c2c670b2497ef1ed7767a498:create

create table halodb.mpd_sci_ing_grp (
    master_id              number not null enable,
    revision               number not null enable,
    mpd_st_source_id       number,
    name_variation_type_id number,
    sender_local_code      varchar2(60 char),
    product_type_id        number,
    comment_sci_ing_grp    varchar2(4000 char),
    mpd_sp_id              number,
    mpd_pi_id              number,
    mpd_sci_ing_grp_id     number default halo.seq_mpd_sci_ing_grp_pk.nextval not null enable,
    scientific_code        varchar2(4000 char),
    last_modified_date     timestamp(6) default current_timestamp not null enable,
    suppress_coding_flag   number(1, 0),
    ing_count              number,
    entity_id              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    halo_code              varchar2(43 byte) generated always as ( 'SIG' || trim(to_char(master_id)) ) virtual
);

create unique index halodb.idx_mpd_sci_ing_grp_master_rev_ak on
    halodb.mpd_sci_ing_grp (
        master_id,
        revision
    );

create unique index halodb.pk_mpd_sci_ing_grp on
    halodb.mpd_sci_ing_grp (
        mpd_sci_ing_grp_id
    );

alter table halodb.mpd_sci_ing_grp
    add constraint ak_mpd_sci_ing_grp_master_rev
        unique ( master_id,
                 revision )
            using index halodb.idx_mpd_sci_ing_grp_master_rev_ak enable;

alter table halodb.mpd_sci_ing_grp
    add constraint pk_mpd_sci_ing_grp
        primary key ( mpd_sci_ing_grp_id )
            using index halodb.pk_mpd_sci_ing_grp enable;

