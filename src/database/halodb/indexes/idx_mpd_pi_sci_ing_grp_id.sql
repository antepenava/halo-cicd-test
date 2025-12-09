create index halodb.idx_mpd_pi_sci_ing_grp_id on
    halodb.mpd_pi (
        mpd_sci_ing_grp_id
    );


-- sqlcl_snapshot {"hash":"f51cc4f94a95ca8cb8c1ad3279709d643697d1d6","type":"INDEX","name":"IDX_MPD_PI_SCI_ING_GRP_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_SCI_ING_GRP_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_SCI_ING_GRP_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}