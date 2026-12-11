Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7ADC606A32D
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 15:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AdMhmg70;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g2dReoj1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qvt28MS9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+QankHhqfc6N2d185LjiDWNkTT27wqSR+5kirop7jqg=; b=AdMhmg70w3fN7Nnmq4v2INNH1U
	mhB8SIAINpBMlaFtB5zksdG7ocfqyhyQXhdYEsNtJ7mKBhn3w2PpLNmO0qCw+erIdO02LlswJoa+g
	NQ5NCk0ZKY9klVDUBFDBhoE7LUzA3PmSYXsVJ+3cfNwTag1ciCaYd7Oglkl1Dy6JRbhN+5XzlPwHD
	LDhy8KTtyQOcSwONt6YM5g/zUm2OXIG5TFq5+qJ3Na9MKnUka6kZnLlxxPFj3rpZsZ1M8PAsO17lB
	FOZzEVGc3vdTYoY/Bw3MX3d8EfgVn9rOdsb5ZbHYDdXuPlKeMw/3o08a9/Uc7+UC0Fiy3Q0VLJyOv
	ZRusz43A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2bU-00000001AXE-2oyx;
	Fri, 11 Dec 2026 15:32:12 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2bQ-00000001AVf-3ZXR
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 15:32:11 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvMUd2303933
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 15:32:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=; b=g2dReoj1zxCfTtx+
	0Fx9LxaQTFo039+xHEBnbhCyNbbj2ALhsiE8yVSMH4Fj4LHLCKf5RbJ7YCo7Ji4k
	gfp39ZBe3srgkj23P9ryKb409xoF6g2h7lIDsFCFu9rjrZo7sjJyPn0aAwt/FDCN
	QKAN1ZN08//vPdWgxI6SNb3j6piZ0GGtHRN4hpynQ0VcKf/XqJKo9afXwV0nsFjQ
	0jPIF74vXvIUgZXFWhJJi7dEVCbOyLPzAHTAe6nNYfUc0vJirSuo0Hu2Af94r7FB
	ov4Tovx09+qN3KvDaJW5FC/bm7DSqbaPKCCzM54rnWJnmCaGVZLctKcQQ/q5u1Xw
	fsql+Q==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhv65-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 15:32:07 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f14314e32eso8984535ad.1
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 07:32:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003127; cv=none;
        d=google.com; s=arc-20260327;
        b=KM7fuBHWypGqNc84eTtjT+uukGm9UNKJmK30q30tmoAcbo/LdNL9fkRaw9+31V5N6a
         9IYmNwoyNPUp9Vva2Y3RxOVWkP7Dt4jOBe6nAg7qYSYuJKjF+/1FUaG9/X03n7w+xRDn
         u2T98RGPZH9gLfSYhQfm0UnRJZEI0Melcbsf9Lox/A94GANFHpf2sXAiqB8THyXZfX44
         vaBsjesTwsqOIRv8Epl5RZnTXVC/UmXZ5olBRaWY7Yi/6qBoYPnPsqTEswq0NTkem4Iv
         UGUWMEdfxqoPHtinD/uJzlUeWNAYkpMhgWfZbp3+iCY/qhjFxRSzs1+HjXYh6FRg6/4S
         3V8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
        fh=blyxO9GxkjWMcqDR4elzCl75hAscVbGfS9IhysGEM2c=;
        b=dpMjaBo5aKjt1Bj9VyQrqGsQbiFyRD+n6u/iCekO2IXglQzR+cchXSIlKLYQAQH+Hk
         qJ38L1hP5cXg7sJwnZh+o7hViWTsBUtQRLwje5JgSqV8Ocb9CJ2YDHwZqPIoLu3o2o+E
         cR+4+ATEkXaqn4Kkn/AXkZfgtTS7zu0397q35ZE7x+qkhAPxSmhVFakswWPzzEBvPSdO
         dweFIucPGJyfy2H+6V3FhB7KvrSSJN4cj7EqfCdenRdoite7E6ylKhLTIj+tt77o1gau
         M2v+l/rzzmabaqSJqNPB0ibWxqaICQdTakxUJ2puU3EvNBgrPoCmpqyp4bUQ1H4RRoDm
         Hm5A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797003127; x=1797607927; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
        b=Qvt28MS9V/B7Y/XlqMfRZ+/zr3FWpQfZWbC63lWg8e6/3pMRMhjLqMBCGq3TLOKWb0
         jbdnLA1Ffu7Jtsp0tya6ZH2kV0jFYxJdftpcZDp3C/oulcb7eQyrEQMk2cDZVaFO3wqT
         q6+XU2c0ZREmpAWKMKHTemrlutV6DH9YUFol1vfi3gpVFxVugDDx2qDAYF536sWoPfgU
         dARJMpad7HdgV+aK4LXsK/fr+VhLx96DqoT58M+r34jIONcA8kvc6vwVk1xX9I11nvr1
         Q3U5RvSFOMZy4uYK9Y9St+AE6vdeAOMlcn+C9GPgZH67xLrgEOReLujKNyET7yiviQb0
         delA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003127; x=1797607927;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
        b=WoRIRvDgWIESUJt64X+UDD4d30PSGrD6PndnU4qA2P7tPiUfuumJe/9FN3s4hwaZ0F
         XicPAGm97txDIDLWDLBp1hNHcZC4q53bSIdTUnBPTtOIurG2OJ1worJIGZsuH7nGrr8D
         3Frr163ca7HWQCIFoQCI5ElqlDehrbvt6RRvd3RGV+u4icGAfN9quF9w5rwqV4dEf2HH
         c9PNBy8xdjkSJYr3sfi7gnaxc5Dzm2I4jngBFldVXw3uXxQE2IAgWFkXlN90NHxVE4zu
         X4pMffO7JrwrXHHkdXJ0MDwe1C4WyG1t6GnAYhZsKjUrQeS6nc2edO5JN6SMOiMQHwdq
         OThw==
X-Forwarded-Encrypted: i=1; AL+hErFzVJ0LkQNw7UjoR3rdZzSq1VvkZ694JOpVPTSrr4oNPkNs5+i/DUJp7a37ZTban1zFXMVOLxRih2g=@lists.infradead.org
X-Gm-Message-State: AB4q+uFY9VBvfJWpMRbx4oHN46M6t3+5ZG1Sx/G9QQzgCISXHllBQFf3
	RXiRhJ8ruqz3TXKjdaWg7k/SdFcSGhwBhU3Bn+p2G/MXhH1L3Ha2mvgDAYon8/J2cg6bJzqrcTg
	RyoVUAofFR9aE6GfY+DJ6JwbWE61QIn/A3m1GnI9VYQPsAJM0lfyGb5nDEMbrSFJMjT0en5XQsa
	YBZ416M5IzfPniHfmpB9X2Ow1G0YURkstT6e4osdlTed0=
X-Gm-Gg: AZFdTZfMN7O3VAEYXarCuC/bQzsrjw/DUmjHoswJzdx3Y8tOTR/R12XAk3YWqBF1M2U
	PhcbkNhuU2Yg85pZjHr1dsSaCAUIHs67mHlK7/GQfdAYRas23mmy0H/VLvfBolaF/H0alkfe9t2
	qI7axRs9JGUZk0XSO/8CC+0CuYylFYpNF1WUjlJYLuyRG0SL4yIH7LA1V4H9J7g1l9eHUU
X-Received: by 2002:a17:902:cf4a:b0:2e9:4175:3065 with SMTP id d9443c01a7336-2f47b59a41amr34560415ad.4.1797003126388;
        Fri, 11 Dec 2026 07:32:06 -0800 (PST)
X-Received: by 2002:a17:902:cf4a:b0:2e9:4175:3065 with SMTP id
 d9443c01a7336-2f47b59a41amr34559995ad.4.1797003125842; Fri, 11 Dec 2026
 07:32:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
 <CAPx+jO_xhY+xmQ+6Mcj2OhKN3P9J-wWv=qJVB6gXk6GJ_n-KnQ@mail.gmail.com> <66df53ae-469f-412c-bec8-29652ec65eca@linaro.org>
In-Reply-To: <66df53ae-469f-412c-bec8-29652ec65eca@linaro.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:31:54 +0100
X-Gm-Features: Aa3M54o0AHyDZKzV7xTB8re2JQy-tjE6ZCuWHLIgFxcrYzvUgzyQ99gUq9qfpQc
Message-ID: <CAPx+jO8U6-AcVDoHaWKQyXT0vNekLXWPNH3KHrkVJTxZfCRyvg@mail.gmail.com>
Subject: Re: [PATCH v6 07/13] pmdomain: amlogic: meson-ee-pwrc: power up
 memories for boot-enabled domains
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-kernel-dev@aliel.fr, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
        linux-pm@vger.kernel.org
X-Proofpoint-GUID: o_qOISAraJqgn-pHM8-rx8Pftgvauv7R
X-Proofpoint-ORIG-GUID: o_qOISAraJqgn-pHM8-rx8Pftgvauv7R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX2JifM4Ihh7tc
 LeI00w5vgh4GlhLIlV+uFOe/RdDRNkTe34Ju6p4gqDadSid1NX7MgOetB1TeHJwdNs8TXsQSBvC
 MVQshxMeX5pBOXDs221oXYyDd2pF+xxy7pbEnU9zFnUlVNxkGoyOVqCKNM3zUz0BI2qbo8Al2/x
 o1iw4TNKxzy3ElPgNRwprkC9BQ/lugTqMwx+UdmRRl6iotiqA5aR4HFzbYQDMBatEBJrLopluNF
 HVKqXqE39i3Y9/Y47pAbYrJ88hp/v9WeqBtktpFbL+AZsJPM4CqGfXUFD0e6EmuPxn5JVwpn66n
 4wXYcYIU/USMgTSW8r8UsPiUK9cJnToXcTR3TdBDWpGqnKBsithT0aHQgnDb9JpOzcIO+5imKWE
 PvFZYjMIqVN8mZ/RsB7kzEGuwMFKtcDeYv4rGXcbXvSgWwArBGu1xb8unMuvssUHnvkKYVWHSAm
 +anOKqnzrVMvsDYI2yQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfXyDHzFBw1QO24
 3dJP93X7kjakPc0BYXjEKN2nA7scV0VK4uy8VCfuQcJVwa2pgSuf5RwlKY1nQT8UgsYobU7lgcH
 +ynQc+klj/MPWZUEBnHD02g2GK190n8=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c1777 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=KKAkSRfTAAAA:8 a=VwQbUJbxAAAA:8
 a=ez_H8jcoNtZoNmzgZRYA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_073210_399720_2082EC55 
X-CRM114-Status: GOOD (  20.43  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgMTEsIDIwMjYgYXQgNDowNeKAr1BNIE5laWwgQXJtc3Ryb25nCjxuZWlsLmFy
bXN0cm9uZ0BsaW5hcm8ub3JnPiB3cm90ZToKPgo+IE9uIDEyLzExLzI2IDE1OjM2LCBVbGYgSGFu
c3NvbiB3cm90ZToKPiA+IE9uIFR1ZSwgRGVjIDEsIDIwMjYgYXQgOToxNOKAr1BNIFJvbmFsZCBD
bGF2ZWF1IHZpYSBCNCBSZWxheQo+ID4gPGRldm51bGwrbGludXgta2VybmVsLWRldi5hbGllbC5m
ckBrZXJuZWwub3JnPiB3cm90ZToKPiA+Pgo+ID4+IEZyb206IFJvbmFsZCBDbGF2ZWF1IDxsaW51
eC1rZXJuZWwtZGV2QGFsaWVsLmZyPgo+ID4+Cj4gPj4gV2hlbiBhIHBvd2VyIGRvbWFpbiBpcyBm
b3VuZCBhbHJlYWR5IHBvd2VyZWQgb24gYXQgcHJvYmUgdGltZSAodHlwaWNhbGx5Cj4gPj4gdGhl
IFZQVSBkb21haW4gbGVmdCBlbmFibGVkIGJ5IHRoZSBib290bG9hZGVyKSwgdGhlIGRyaXZlciBy
ZWdpc3RlcnMgdGhlCj4gPj4gZ2VucGQgaW4gdGhlIE9OIHN0YXRlIHdpdGggR0VOUERfRkxBR19B
TFdBWVNfT04gYW5kIG5ldmVyIGNhbGxzCj4gPj4gbWVzb25fZWVfcHdyY19vbigpLiBBcyBhIHJl
c3VsdCwgdGhlIG1lbW9yeSBwb3dlci1kb3duIGJpdHMgb2YgdGhlIGRvbWFpbgo+ID4+IGFyZSBu
b3QgdG91Y2hlZC4KPiA+Pgo+ID4+IHB3cmNfZWVfaXNfcG93ZXJlZF9vZmYoKSBvbmx5IGNoZWNr
cyB0aGUgdG9wLWxldmVsIHNsZWVwIGJpdCwgc28gYQo+ID4+IGJvb3Rsb2FkZXIgdGhhdCBlbmFi
bGVkIHRoZSBWUFUgd2l0aG91dCB3YWtpbmcgZXZlcnkgbWVtb3J5IGJsb2NrCj4gPj4gbGVhdmVz
IHRob3NlIG1lbW9yaWVzIHBvd2VyZWQgZG93biwgYW5kIG5vdGhpbmcgaW4gdGhlIGdlbnBkIGZy
YW1ld29yawo+ID4+IHdpbGwgd2FrZSB0aGVtIHNpbmNlIHBtX3J1bnRpbWVfcmVzdW1lX2FuZF9n
ZXQoKSBpcyBhIG5vLW9wIGZvciBhbgo+ID4+IGFsd2F5cy1vbiBkb21haW4uCj4gPj4KPiA+PiBU
aGlzIGlzIGEgcHJlcGFyYXRvcnkgY2hhbmdlOiBhIGZvbGxvd2luZyBwYXRjaCBkcm9wcyB0aGUg
ZXhwbGljaXQKPiA+PiBISElfTUVNX1BEX1JFRzAgd3JpdGUgZnJvbSB0aGUgbWVzb25fZHdfaGRt
aSBkcml2ZXIsIHdoaWNoIHJlbGllcyBvbiB0aGUKPiA+PiBwb3dlciBkb21haW4gdG8gcG93ZXIg
dGhlIEhETUlUWCBtZW1vcnkuCj4gPj4KPiA+PiBTaWduZWQtb2ZmLWJ5OiBSb25hbGQgQ2xhdmVh
dSA8bGludXgta2VybmVsLWRldkBhbGllbC5mcj4KPiA+Cj4gPiBUaGlzIGxvb2tzIGxpa2UgYSBz
dGFuZGFsb25lIGltcHJvdmVtZW50IGZvciB0aGUgcG1kb21haW4gZHJpdmVyIHRoYXQKPiA+IEkg
Y291bGQgcGljayB1cCBmb3IgdjcuNT8gUGxlYXNlIGxldCBtZSBrbm93IGlmIHlvdSB3YW50IG1l
IHRvIHF1ZXVlCj4gPiB0aGlzLgo+Cj4gWWVzIHBsZWFzZSBxdWV1ZSBpdCwgYW5kIGFkZCBteToK
PiBSZXZpZXdlZC1ieTogTmVpbCBBcm1zdHJvbmcgPG5laWwuYXJtc3Ryb25nQGxpbmFyby5vcmc+
CgpUaGFua3MsIGRvbmUhCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlz
dHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1waHkK
