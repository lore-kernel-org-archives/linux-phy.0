Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C99F606A32F
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 08:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aVuCRr+a;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JkLpUUv+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ivonSIcU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KDOht0gqqFLumoOG/YNqSXDH1WC3JZ1x5JNyNic5C0I=; b=aVuCRr+aKqLWxviWwhiOw2WrSn
	+dlh+dN11Q6pdWjqSzZzjQ705YmtSU4zC2LHj5qDDWZ9gxyo8nkNJ2DhNeUJmlw6jj6TVB7Rm7rmN
	4xQQE4TSELAp0HOWTkv9In4H4cFYVdwQSr1IIecX/Qj0fe5UhVdMx0ax69tdaYTycYaD9i4ERZP54
	YXH/FUbhs5PlO/FcdMMZpqrSdOWytGNfzY6xSApzZsXxcR/beZpg/WHXhIXZArHQvkFRWWsBq428Y
	xEXOhXVRTUa4/mbQuABEQftQjyljKwneClN8aJO73vZUnp0AyoxElGyAmPRE2BFyOBBUe2oVaoHYR
	wlKzmXVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJMY-000000073S1-0KE5;
	Tue, 01 Dec 2026 08:37:22 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJLt-000000073Dp-30E6
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 08:37:19 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16mg1S469077
	for <linux-phy@lists.infradead.org>; Tue, 1 Dec 2026 08:36:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=; b=JkLpUUv+XzI7zVkt
	tF+av1CsD1nlkRV+SJmnxOXMTLgbdctveOK0HgQx/im32/0qbE6utiA++l6AGoOO
	VPrDO5kJU/vUSfztvK/v4zSFXYodXEEXI8dGYIGrd9MNV3WREKnUNpAj3jPLmJQS
	kYHx63PqU8mo8/dOlK5y0iGtdR2OtA6lA0iXmNxyNHIUdAaGvl9n4eiVCfID2s1v
	PzdeuJDC4z2ZVwP1XGoGrYiyDQJcw20p/AGH/yh/kDviOqtpb0EPpH0BTZkpMdUT
	9Jv1sfh+CBx4cTabIJhxfbrB/hlgT3Trpj/nXgT4ZH/8Jy/KZjCqBxRzo0gWSfnH
	CSPHDQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa20ebu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 08:36:37 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so10238571a91.0
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 00:36:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114196; cv=none;
        d=google.com; s=arc-20260327;
        b=AB0ziQbCerB7VoBJpiNKENyySbHqYdaBjQZ51Jh4Btx7lel2v+uXXmJ5ZuvkD8xVQu
         8vIVJX2C3R9Se2sR62UX6HjAOhZaqRJUF2nketqOd1KlaLXHCDYWmB5YPa4jhgYg1Omm
         jj55LnQ5v24tmh7Fg6wtfSmJDvU4O+iY3EbhiCpFtqECmpSiTtUeM/KglnS+ZK+LdTQy
         WOBaMO6XjkZWBWCvswuUzim/z2laU71xjtDvrLE6Q/c2T/KEDyPOhAxjw/uLbCR1zL43
         uvUTfsxKgP8uX7Xa7dWsn45iYyW3gL7OahotI+qp/577UdFeifBs2iJjy1UeJX/rr1Gs
         59Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=;
        fh=h/XyKKicAQ3eVjnI0/Qh55n1rIzKnEBzpao5w9sDKb4=;
        b=W+MMSeLbOcEn+UflEYaFfMxXcyi7P5Hv/7RZF83Hg+HESTx3Bt3Bice9psU0PUM4eD
         1lyBEsObUpIK7gt3WBMosX7erPByJRFQb55V2lpT80e5kCH73xPQCiR15mlStKL1QR96
         lFyQIaINlp7XifRaT/BfwwYEJn6IBtAQ+UD0fc13QkE/CMmHrF6HSmPohtIXkWOi1PS1
         lk0iES0lboyaRW/F90XW+w6brQPhEO5jH9IjkRaeoHSc6je/DOFyB7Yzzf6SjflTtx+S
         KFmlVGTgdjLsaBaRfEgD8UvzroD3NCGZp52bR6DLmMXt8Kz0eomG6ogU0uqmjRaqx3nz
         K/bA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114196; x=1796718996; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=;
        b=ivonSIcUHcx8wVCzH+QjIWeH8LO/KYzV4dzxUcCHtVCYsyqyKi9nAC+srQ3nyToEmZ
         yyvlbzrlHCbThLI3p6qxohSZZ+lcO5ENJNTp0B3IgbHPpeBhniw80R6ONQxYtVgdaPWO
         55vQv06xuYNbHJZvWDGes/cLmmNcEa7uDEbBx8zVmn2kly7yX646ooxCj+xAEVv2zrH0
         eO0TydxexPNmhOp3mfqp3GTnB7yy0zjRJBvK43JBTNs+3Mad66naHIAUcCbx+k3q2rhw
         mi64OQT4bKkzb3+Eozl+IhkhXg9NG95gGecFfflAGs79Qz7mjr5BZwZh5XLH+uzzY4du
         EY7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114196; x=1796718996;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=;
        b=eofsigsmJuU51KKkT9hj4SpRws3RVXr9YLZJX4HSXv1UFYERtN3sddq9yUlWR9HTeo
         UB8fYuo1WMuJ5nrKotq2UP4mVnOGxsfQcetbwOmkphfuKoiYkFVdOqkBPwW26Oaf/mLk
         oRnDzSXnb7yjl+3D4DSsRqtOQ6nU8WpT4KzY3I6S45ChtzLzY4/pgtdTLqKNoxXsbUC9
         A5K3iXyvoPf1iW5iodMDr41725odN5KMYgjimt6MxQbgvOCh7hjVbhQINmyzrug/kJnC
         jcDDtDwkChB4YF4Q0rIQljM9GnHsHlF+K+G+cFfCztoYSQwDgV7KsjdN1i+ui3ssrv8V
         4nyQ==
X-Forwarded-Encrypted: i=1; AL+hErERpAqruCIVMgNijCBjijD7KvLJyviUAylf7Lj5qYqI6QJELarDM06E6/wwsBNSZEIWyZet9aHyLIM=@lists.infradead.org
X-Gm-Message-State: APuU4Z94/y0zO1Ze4vFK4RlR8V5Uxu7BbBOsNdhb9DS460OIqCQhPbGH
	1bb2t3zIReTJ2xLF0O4+sNxwRygsEBvWLVslxggpddcPaqWNmWl9+gw6A/T7mDtSNkHFi7W1/hL
	aVrXZTBgWwYYGnwnBXCskp6/EPWSrawSaQECwMEqfpU3WDdO8NI+xx4xF9mT7EpMtHkvAvT1cGp
	Cl26VM1AHG4H8d8vCBmFFIl99oL+k7NAkQnKGp6+KndBo=
X-Gm-Gg: AZFdTZcl9llGxa+noQrvx7cf9yCmuXs1ux1GneIT0pklntOraAk9QOXFIBlXwY7F9ze
	7Vws7K3WNM0XjI6pErJ9RZE1G+lnW/4ZoJl43OVryaKSHO/Nh+jS9L6goLRJmNAwSCuP2O+Gu+G
	vDLhu+S5WNwVbQoDCugFunBrB3331NBwRS+n7e3hicG3l/Kv9hj0LQeY3ZZw==
X-Received: by 2002:a17:90b:5287:b0:3b0:d35d:bb86 with SMTP id 98e67ed59e1d1-3b41c8fe261mr36257143a91.15.1796114195824;
        Tue, 01 Dec 2026 00:36:35 -0800 (PST)
X-Received: by 2002:a17:90b:5287:b0:3b0:d35d:bb86 with SMTP id
 98e67ed59e1d1-3b41c8fe261mr36257112a91.15.1796114195334; Tue, 01 Dec 2026
 00:36:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120-zx29usb-v1-0-b0433258e51b@gmail.com> <20261120-zx29usb-v1-3-b0433258e51b@gmail.com>
 <CAPx+jO_zuvcNnBWqUKJHJ246xEDb=FbN6FYKcrN+p6ERmjg2tQ@mail.gmail.com> <qBBdBMwWSaK2Eq9RGMmPfg@gmail.com>
In-Reply-To: <qBBdBMwWSaK2Eq9RGMmPfg@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:36:24 +0100
X-Gm-Features: Aa3M54qZCp23OmPo4t32xjWJdJKFa4uUaaXXh1cJPFf2BmV1k5GPCJlVqOBSdug
Message-ID: <CAPx+jO-TqJzaamp+d8mEyKKYKP3a_qyXimh=GTRzTPRyR9Ok6Q@mail.gmail.com>
Subject: Re: [PATCH 3/6] pmdomain: zte: Add a zx297520v3 power domain driver
To: =?UTF-8?Q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>, Lee Jones <lee@kernel.org>,
        Ulf Hansson <ulfh@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>,
        Navid Ghahremani <ghahramani.navid@gmail.com>,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-phy@lists.infradead.org
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0e8715 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=BqzBqfVobp0Nmh0kSMIA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: Z1l9Jl8o8IiDbmgkihLb0Myr6aFYLTSg
X-Proofpoint-ORIG-GUID: Z1l9Jl8o8IiDbmgkihLb0Myr6aFYLTSg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfXyxfNfFU5WokS
 5cH+bYwgRPSh5ZGVTXiaILYmwJ9bVobxn9qYfODbT7/EeiR4I52HF+mTumjrsRSqGmzrJR1aV5w
 o0G0T942uQ90qKo6pME5HrJGZKTJV6Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX1zPtektAhRQR
 z20UpRYrDzimMunwEfeBwq4TZExaR1A5I2h1b+zjmXbOdPOm/lQL+vZ36yNEPH4xcQGonEGpDAp
 QSTAGaZh8CaxGMFRdtAUj7ERateTHUS3kIA/zwpGL5TeQo0I4wPeDuVvmlFfEQH5u9LXw8fsRwx
 k2+N64U512zo7bxbNB6AKtP9NIBDaYSK6uSWAVUrsIF1LU6NwKP/b6wMvg0bg4G0aQCSZzoGlWD
 6B6rb139rt/5sDf03Cz2wli1nirGmrnNZWGTPnCZj7BhjTAIjlT8pE3b6M0S/np3gqcwoysGNSJ
 1WSmgDArlkN3ns+GsoyxUZfQmw/IzIyOKV2o3YiFhdnGFlX3+7AQTsch4Vz7biefrBCGzrgHp8/
 u6Y0u3poJUkxiawyQDiSr4Aj6pyP8h8wJjjVDqJm8+FzGjfKxr7lw4UXvFAyh6wrUljYHl3trLB
 7I2VSy4qn8er/uWZtog==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010034
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_003641_946279_CCD2E7E2 
X-CRM114-Status: GOOD (  27.32  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBOb3YgMjYsIDIwMjYgYXQgNzowOeKAr1BNIFN0ZWZhbiBEw7ZzaW5nZXIKPHN0ZWZh
bmRvZXNpbmdlckBnbWFpbC5jb20+IHdyb3RlOgo+Cj4gSGkgVWxmLAo+Cj4gVGhhbmtzIGZvciB0
aGUgcmV2aWV3IQo+Cj4gQW0gRG9ubmVyc3RhZywgMjYuIE5vdmVtYmVyIDIwMjYsIDE1OjI2OjIw
IE9zdGFmcmlrYW5pc2NoZSBaZWl0IHNjaHJpZWIgVWxmCj4gSGFuc3NvbjoKPiA+IFRoaXMgZG9l
c24ndCBiZWxvbmcgaW4gdGhpcyBwYXJ0aWN1bGFyIGRyaXZlciwgYnV0IHJhdGhlciBpbiB0aGUg
Z2VucGQKPiA+IGNvcmUuIEluIGZhY3QsIHdlIGhhdmUgYSBwcm9wb3NlZCBwYXRjaCBbMV0gdGhh
dCBpcyBiZWluZyBkaXNjdXNzZWQ7Cj4gPiBidXQgdGhlIGJpZ2dlciBxdWVzdGlvbiBpcyBpZiB3
ZSBuZWVkIGdlbnBkIHByb3ZpZGVyIGRyaXZlcnMgdG8gYmUKPiA+IHJlbW92YWJsZSBhdCBhbGwu
Cj4gPgo+ID4gV2hhdCBpcyB5b3VyIHVzZSBjYXNlIGZvciB0aGlzPwo+Cj4gSXQncyBleHRyYXBv
bGF0ZWQgZnJvbSB0aGUgY2xvY2sgc3lzdGVtIG1haW50YWluZXIncyByZXF1ZXN0IHRvIGtlZXAg
Y2xrCj4gZHJpdmVycyBidWlsZGFibGUgYXMgbW9kdWxlcy4gVGhlIHBtZG9tYWluIGlzIGV2ZW4g
bGVzcyBjcml0aWNhbCB0aGFuIGNsayBhbmQKPiBjYW4gZWFzaWx5IGJlIHVubG9hZGVkIGFuZCBy
ZWxvYWRlZCwgZXZlbiB0aG91Z2ggSSBkb24ndCBzZWUgbXVjaCBwcmFjdGljYWwKPiBhcHBsaWNh
dGlvbi4KPgo+IEkgc2VlIHRoZSBmb2xsb3dpbmcgb3B0aW9ucywgaW4gb3JkZXIgb2YgcHJlZmVy
ZW5jZToKPgo+IDEpIFNpbXBseSByZW1vdmUgdGhlIGRldmljZV9saW5rX2FkZCgpIGNhbGwgZnJv
bSB0aGUgZHJpdmVyIGFuZCBhZGQgYSBsaW5lIHRvCj4gdGhlIHBhdGNoIGRlc2NyaXB0aW9uIHRo
YXQgdGhpcyBpcyBkZWxpYmVyYXRlIHRvIG1heWJlIHNodXQgdXAgU2FzaGlrby4KPgoKSSBzdWdn
ZXN0IHRvIHN0YXJ0IHdpdGggdGhhdCBhbmQgY29uc2lkZXIgYSBmaXgvaW1wcm92ZW1lbnQgb24g
dG9wLgoKPiAyKSBTZXQgLnN1cHByZXNzX2JpbmRfYXR0cnMgPSB0cnVlIGFuZCBtYWtlIHRoZSBv
cHRpb24gYm9vbC4KPgo+IE5vdGUgdGhhdCB0aGUgTUZEIHBhcmVudCBpcyB0cmlzdGF0ZSBhbmQg
dW5iaW5kYWJsZSwgYnV0IHRoYXQgc2hvdWxkIGJlIG9rIGFzCj4gdGhlIHBtZG9tYWluIGNvbnN1
bWVycyB0YXJnZXQgaXRzIG93biBub2RlLgo+Cj4gLnN1cHByZXNzX2JpbmRfYXR0cnMgPSB0cnVl
IGNvbWJpbmVkIHdpdGggdHJpc3RhdGUgaXNuJ3QgZ29pbmcgdG8gaGVscC4gVW5saWtlCj4gdGhl
IHBoeSBzdWJzeXN0ZW0sIHBtZG9tYWluIGRvZXNuJ3QgaG9sZCBhIHJlZmVyZW5jZSB0byB0aGUg
ZHJpdmVyLCBzbyB5b3UgY2FuCj4gcm1tb2QgdGhlIHBtZG9tYWluIGRyaXZlciB3aGlsZSB0aGVy
ZSBhcmUgYWN0aXZlIGNvbnN1bWVycy4KClllYWgsIHdlIG5lZWQgdG8gbWFuYWdlIG1vZHVsZV9p
bml0L2V4aXQgYXMgd2VsbCwgdG8gcHJldmVudCB0aGUKbW9kdWxlIGZyb20gYmVpbmcgdW5sb2Fk
ZWQuCgpPbiB0aGUgb3RoZXIgaGFuZCwgaWYgdGhlcmUgcmVhbGx5IGlzIGEgdXNlIGNhc2UgZm9y
IHRoaXMsIHBlcmhhcHMgd2UKc2hvdWxkIGFjY2VwdCB0aGUgcGF0Y2ggdGhhdCBpcyBmb3IgZGlz
Y3Vzc2lvbiBbMV0uIElmIHlvdSB0aGluayBpdAptYWtlcyBzZW5zZSwgcGxlYXNlIHJlcGx5IHRv
IHRoYXQgcGF0Y2guCgpLaW5kIHJlZ2FyZHMKVWZmZQoKWzFdCmh0dHBzOi8vbG9yZS5rZXJuZWwu
b3JnL2FsbC8yMDI2MTExMi0wMS1wbS1kZXZpY2UtbGluay12MS0xLTg5MzJlMDg2MjM3OEBrZXJu
ZWwub3JnLwoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJh
ZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtcGh5Cg==
