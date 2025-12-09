create index halodb.idx_mpd_sub_name_misspelling_owner on
    halodb.mpd_substance_name_misspelling (
        owner_org_id
    );


-- sqlcl_snapshot {"hash":"f4f51aad6e0ac7adc38992a1ded4e13e770f1bc1","type":"INDEX","name":"IDX_MPD_SUB_NAME_MISSPELLING_OWNER","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUB_NAME_MISSPELLING_OWNER</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_NAME_MISSPELLING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>OWNER_ORG_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}