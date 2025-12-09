create index halodb.idx_mpd_pi_name_variation_type_fk on
    halodb.mpd_pi (
        name_variation_type_id
    );


-- sqlcl_snapshot {"hash":"4aed016ec38b62efd0eeedcbea8c230608bfde40","type":"INDEX","name":"IDX_MPD_PI_NAME_VARIATION_TYPE_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_NAME_VARIATION_TYPE_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>NAME_VARIATION_TYPE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}