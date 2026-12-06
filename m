Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E51B606A321
	for <linux-phy@archiver.kernel.org>; Sun,  6 Dec 2026 10:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=op4MSSqA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ib/Jtz02;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KZxn1M+P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4Je1BJP4v+a7MSNVW/ptoxxuHZMI+E2Tb8bADz+y2nw=; b=op4MSSqAaDNBdic+Exh04txLe7
	h6oUZSiRONTD6C2YfyEhbMNdkAvoPqHtHCOPpYiSXVCDh5CDn4iyO+LVh4/kCKQIQ3k+edveaG3jN
	JkmZkpxfeMY9pqKLG7PGNjfBjAfY6YeG+L3mzAaxBOrUQXXWWUqlUkW+XG0JUV9xaG0uPbv8gtgpx
	cyc/HkeEOoDhMKDcoFaDgd7RBVw5U+cRRr7yi20CC85kM3pxeHtcjO6dqoPp5gm7MUdRDGv0+49T7
	iMyjbY1UiPukOnpjJG0f3xizirEhJeHeTN/Ag24FyH+yvO06lrpDqjM9Uxw/lZca45GaTReFT1xBV
	6uLT9dYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa9AR-00000003T59-1w8B;
	Sun, 06 Dec 2026 10:08:27 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa9AO-00000003T4Z-47yz
	for linux-phy@lists.infradead.org;
	Sun, 06 Dec 2026 10:08:26 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66a9ma4079805
	for <linux-phy@lists.infradead.org>; Sun, 6 Dec 2026 10:08:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7MbRIz3LjtRSyryrOExXlE+kBpRrwcrHRPI0tzoHPgE=; b=Ib/Jtz02Z47NOQqd
	+k8JeqJ12j6Fgs2/qReZ4Lh68ALgpdtkZCK+8crmPP+NZw6Lz0zgG+5zYSscAP5J
	ZVrxEMKffwwYGHXP+hwAqvdx1njXr7mnw0ZSzvE2hA4+nacz0dGygfeYW979wAZY
	p8Mvgn9V5nFwAKySM06GZtlqlqCTgdqQKBA/ScdqQ2fCSC2jmp3JoSagE8YMsZu2
	rPR4cEUgeFVwsITp8I2m0QD4uteYdIi3R4zaJcDiBKS/+HggKeDav8DVi7nYzjL0
	WDxlbx9RoWaHPpTQnHBoOmDZ3WKbJCZshGw18YXNKIJmbhFFevQGhlJjb1VR0fye
	igdAtQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc3a39-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Sun, 06 Dec 2026 10:08:23 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9308eafb465so552746285a.2
        for <linux-phy@lists.infradead.org>; Sun, 06 Dec 2026 02:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551702; x=1797156502; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7MbRIz3LjtRSyryrOExXlE+kBpRrwcrHRPI0tzoHPgE=;
        b=KZxn1M+PZBvGtuGFQ1RDmLuPKDk2ZDH0xorPauvvdZjSwjElo2xX+FptWwd+ux4mPp
         RBE5H5wN5i1qRTDeUEcJOUO2wxoJ6DZuXiTDcuRXT4rcRB5Va/ajE48kmhCcF6glKylC
         nZdkN/lmXDOawvOqhB3lfdb5YFaWxNuI4qxUSeZRIgw6Mm/IzMBqjZqVn2F1rPPNqrB4
         pdffllGSbeJQ3iSCtVIP3JSnBJUizQ+k3s78unNCRUx3rxbPeAYnmo28haWAcmf19Dri
         aGocoaISkRHKHf4CfclPId0iN3gq+JK4amgeoN4417TcfT6Gpb/8mKsqqpdJ+JBybTLt
         KTew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551702; x=1797156502;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7MbRIz3LjtRSyryrOExXlE+kBpRrwcrHRPI0tzoHPgE=;
        b=fgyUEWDdEwOdt+G7lRhsN0K93jyBuh+89VBOgu77M/GCUCM8f2dof1DpzoJya3zNZU
         /Dv3baYfIafcIo/vi4+ZozIsS1+azdtbAZZ+JEjvDNDft4D2pzvd8YsBmeUmuvORGQwc
         q2Mgs+sw76dUfzjCzwxiqj6GAzwVzMJTh7t9ccKrIL+VQZRFOTnC0v8xEBV7YAAcHHFd
         M/xfSMH/Bky40aAn8rugBzOnw2RUWGzZB+PR36Q9xijvQb9ccSAP6kzbcabS/0Qrl/Yl
         vkdTmsSVpmgcHYhShzlHstNjggOlVf2plMcKZsvvtS+7u2Ub2Eng5h1XBLDXZoDBkEvL
         pFMw==
X-Forwarded-Encrypted: i=1; AL+hErG9zIC9mmBV185FBKEvQ8Rxr0gm8C1wX5TvqfxLD1Dh0K7AMz0VOKv/CkNdiwgGFn6TWxhv/gB3COs=@lists.infradead.org
X-Gm-Message-State: APuU4Z900otr64hGIqiP//QAxtHidC0yujFXTLTCv3Gu9KRT6JQCyx+B
	6yMZE2qUR+OXVeEMvxbBRFa+OMC6wV1UTexIztLSIAZGs+pkrqqK57s+LL4kKH8T0aticAAHvfK
	yaprKghWBYGdNUCxXLCox5QWZ56rN1tsqfNLB9UuYYOEKNHFxxrPKFup9P0H4azlozbJW
X-Gm-Gg: AZFdTZcKMxA00byWHm5HHt0/KHPuEfEOf4TnDCp0eK+A2ybalzNsmBuaFSYc8u8EaMt
	HBmMZN/v/lMOz8dtH5xKm1hMBekmJUoX78rJJqPfm21ugWD36Gd2qzQtxmj+8x5+VlmkbHhFzBM
	r8Ma/nsMchlnCnKMTTDfoNkjUWxzaHfMWgyLmFmGzUZqqay/wNE8vWSaAwSnJmKlFs1maBDA3GE
	Oi1vPQuLv+welBHyMgZuL8T9FGYbnFQAOOie1IC3BsBwgt8hvG94PiNR7tpRrnYsn/QZRDBpFc0
	69aIfDXbpXfrH//8hh64r1ob1bMcklUDhSHYG62kSeiFSt8xeYx6XC88UdejHP4NVeX57fzzr9L
	FmC/OpzDyCcXrdrx7DD+d1q8OmMEcUv7r3+MlNpoy5mySSuAw0dJWflKJpj984KDVrD8Nd1qFHK
	KeETZss34sA/WQhlUPcixl2gqSpMsx0b1y12W09UJQ5z8IDCczy0ckdOuRPyJ5
X-Received: by 2002:a05:620a:8013:b0:949:64c2:1630 with SMTP id af79cd13be357-94a82de8753mr1113428385a.47.1796551702508;
        Sun, 06 Dec 2026 02:08:22 -0800 (PST)
X-Received: by 2002:a05:620a:8013:b0:949:64c2:1630 with SMTP id af79cd13be357-94a82de8753mr1113423885a.47.1796551701825;
        Sun, 06 Dec 2026 02:08:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b01f9bb0c9sm6808771fa.24.2026.12.06.02.08.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:08:19 -0800 (PST)
Date: Sun, 6 Dec 2026 12:08:16 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: Re: [PATCH v4 05/10] drm/msm/dpu: Add missing INTF_9/INTF_10
 interrupts
Message-ID: <sm7gng6nt32eyhpq3ocbbwdlbjajxeik3lsdpmhhxzolauhizm@xetm7i5jmcp4>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-5-a899d23af07a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261203-nord-drv-dt-v4-5-a899d23af07a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX3ME7IXDAX/nW
 W9bkGHqOxLt66ni4r881KqvJI2M15SVvKIMzAC+7e9l81pPJ2NvRaGYA4wFrKRluw7zaYiXViTh
 krvN7xyKKe9QsneIDSgc9Bje58bj5fs=
X-Proofpoint-ORIG-GUID: Zw2AZg8xQ7LYXLsJiziccu3RV5wy6AhA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX6+TODRxQzYG9
 ecygxOCCAk7OIdyLIdBkOLwC78i3mcZx5LLVvnwUTJiet9CjDzKbPyz7s8CqfczMEwZusZc6Li7
 XdD/ZbOGcLYyFNMb9Nvnbw8U5iLw8xZcRs1xEXJGRxamuY91J59lD0gsOuNDBl+HMQ3x8LCABI4
 eGQ+pFEGD1UUeFX/VUT+yBHqTmITzJKP2ZK59CEWniXEtI+W89rSkEo7onxq42+pEDiRm1VwOC3
 twVIZQLXu6ZV+BVGAVpCQz1H/7DHEKT5s0Fd6osdN5vjT50pcBuDNEmGw4Am8FrMsQtOh8gcbL3
 iyyX6F1xuBuASf4E4FF/zxUlfPwwoq1d42GNi3qNVzzJXbkxIVwroQXb1gE68BLDevenMFWht/N
 YJrLpzqxsn5ePiTTk0W8QacIh8kiS3p8Riyd/5Mn4APhlzM1jY5hbHm/yXnNDFt87/D++UsJVwU
 uRolsCRnFEkKujYntEg==
X-Proofpoint-GUID: Zw2AZg8xQ7LYXLsJiziccu3RV5wy6AhA
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b153417 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=axwNCnHJ3kynPT85DcUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_020825_163429_B745EEF1 
X-CRM114-Status: GOOD (  18.24  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMDMsIDIwMjYgYXQgMDQ6MDY6MTVQTSArMDUzMCwgTmFiaWdlIEFhbGEgd3Jv
dGU6Cj4gTm9yZCByZXF1aXJlcyBJTlRGXzkgYW5kIElOVEZfMTAuIEhvd2V2ZXIsIGVudW0gZHB1
X2h3X2ludHJfcmVnIHJlbGllcwo+IG9uIGFsbCBNRFBfSU5URm5fSU5UUiBlbnRyaWVzIGJlaW5n
IHNlcXVlbnRpYWwg4oCUIE1EUF9JTlRGbl9JTlRSKCkgbWFjcm8KPiBjb21wdXRlcyB0aGUgaW50
ZXJydXB0IGluZGV4IGFzIE1EUF9JTlRGMF9JTlRSICsgKGludGYgLSBJTlRGXzApLgo+IEFwcGVu
ZGluZyBJTlRGXzkgYW5kIElOVEZfMTAgYWZ0ZXIgdGhlIHRlYXIgZW50cmllcyB3b3VsZCBicmVh
ayB0aGlzCj4gYXNzdW1wdGlvbiwgY2F1c2luZyBEU0kgdGVhciBpbnRlcnJ1cHRzIG9uIGV4aXN0
aW5nIHBsYXRmb3JtcyB0byBtYXAgdG8KPiB3cm9uZyBpbnRlcnJ1cHQgcmVnaXN0ZXJzLgo+IAo+
IEZpeCB0aGlzIGJ5IGluc2VydGluZyBNRFBfSU5URjlfSU5UUiBhbmQgTURQX0lOVEYxMF9JTlRS
IGJlZm9yZQoKVGhlIGNvbW1pdCBtZXNzYWdlIGlzIGluYWNjdXJhdGUsIHRoZXJlIGlzIG5vdGhp
bmcgdG8gZml4IGJlY2F1c2UKSU5URl85L18xMCB3ZXJlIG5vdCBkZWZpbmVkLiBQbGVhc2Ugd3Jp
dGUgYSBjb3JyZWN0IGNvbW1pdCBtZXNzYWdlLgoKPiBNRFBfSU5URjFfVEVBUl9JTlRSIGFuZCBN
RFBfSU5URjJfVEVBUl9JTlRSLCBrZWVwaW5nIHRoZSBzZXF1ZW50aWFsCj4gYmxvY2sgaW50YWN0
LiBBZGQgdGhlIGNvcnJlc3BvbmRpbmcgcmVnaXN0ZXIgZW50cmllcyB0bwo+IGRwdV9pbnRyX3Nl
dF83eHh4IGFuZCBkcHVfaW50cl9zZXRfMTN4eC4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBNYWhhZGV2
YW4gUCA8bWFoYWRldmFuLnBAb3NzLnF1YWxjb21tLmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBOYWJp
Z2UgQWFsYSA8bmFiaWdlLmFhbGFAb3NzLnF1YWxjb21tLmNvbT4KPiAtLS0KPiAgZHJpdmVycy9n
cHUvZHJtL21zbS9kaXNwL2RwdTEvZHB1X2h3X2ludGVycnVwdHMuYyB8IDIwICsrKysrKysrKysr
KysrKysrKysrCj4gIGRyaXZlcnMvZ3B1L2RybS9tc20vZGlzcC9kcHUxL2RwdV9od19pbnRlcnJ1
cHRzLmggfCAgMiArKwo+ICBkcml2ZXJzL2dwdS9kcm0vbXNtL2Rpc3AvZHB1MS9kcHVfaHdfbWRz
cy5oICAgICAgIHwgIDIgKysKPiAgMyBmaWxlcyBjaGFuZ2VkLCAyNCBpbnNlcnRpb25zKCspCj4g
Cj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9tc20vZGlzcC9kcHUxL2RwdV9od19pbnRl
cnJ1cHRzLmggYi9kcml2ZXJzL2dwdS9kcm0vbXNtL2Rpc3AvZHB1MS9kcHVfaHdfaW50ZXJydXB0
cy5oCj4gaW5kZXggMTQyMzU4YTEwNWM1Li43YjhhMDRmOGQyMDkgMTAwNjQ0Cj4gLS0tIGEvZHJp
dmVycy9ncHUvZHJtL21zbS9kaXNwL2RwdTEvZHB1X2h3X2ludGVycnVwdHMuaAo+ICsrKyBiL2Ry
aXZlcnMvZ3B1L2RybS9tc20vZGlzcC9kcHUxL2RwdV9od19pbnRlcnJ1cHRzLmgKPiBAQCAtMjcs
NiArMjcsOCBAQCBlbnVtIGRwdV9od19pbnRyX3JlZyB7Cj4gIAlNRFBfSU5URjZfSU5UUiwKPiAg
CU1EUF9JTlRGN19JTlRSLAo+ICAJTURQX0lOVEY4X0lOVFIsCj4gKwlNRFBfSU5URjlfSU5UUiwK
PiArCU1EUF9JTlRGMTBfSU5UUiwKPiAgCU1EUF9JTlRGMV9URUFSX0lOVFIsCj4gIAlNRFBfSU5U
RjJfVEVBUl9JTlRSLAo+ICAJTURQX0FENF8wX0lOVFIsCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMv
Z3B1L2RybS9tc20vZGlzcC9kcHUxL2RwdV9od19tZHNzLmggYi9kcml2ZXJzL2dwdS9kcm0vbXNt
L2Rpc3AvZHB1MS9kcHVfaHdfbWRzcy5oCj4gaW5kZXggMGU2NWJmNWRkYzRhLi43ZWNjYjRkMmM2
NWUgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL21zbS9kaXNwL2RwdTEvZHB1X2h3X21k
c3MuaAo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9tc20vZGlzcC9kcHUxL2RwdV9od19tZHNzLmgK
PiBAQCAtMjI2LDYgKzIyNiw4IEBAIGVudW0gZHB1X2ludGYgewo+ICAJSU5URl82LAo+ICAJSU5U
Rl83LAo+ICAJSU5URl84LAo+ICsJSU5URl85LAo+ICsJSU5URl8xMCwKPiAgCUlOVEZfTUFYCj4g
IH07Cj4gIAo+IAo+IC0tIAo+IDIuMzQuMQo+IAoKLS0gCldpdGggYmVzdCB3aXNoZXMKRG1pdHJ5
CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
