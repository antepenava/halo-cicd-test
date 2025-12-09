-- liquibase formatted sql
-- changeset HALODB:1764329709552 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_pi_to_sub_grp_pit_vw.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_pi_to_sub_grp_pit_vw.sql:null:6684fdbd6bfc583001e65b3fa0a207a20bc88696:create

create table halodb.mpd_pi_to_sub_grp_pit_vw (
    mpd_pi_id                      number not null enable,
    halo_code_pi                   varchar2(60 char),
    product_type_id                number,
    name_variation_type_id         number,
    product_name_variation_display varchar2(4000 char),
    substance_preferred_name       varchar2(4000 char),
    halo_code_sub_grp              varchar2(60 char),
    substance_group_name           varchar2(4000 char),
    count_pi                       number,
    count_sp_pi_links              number,
    count_sp                       number,
    count_ings                     number,
    count_substances               number,
    count_substance_grps           number,
    count_all                      number
);

