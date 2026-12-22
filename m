Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61178606A31A
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 06:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aH+Xn73p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZzAxr8eB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BF0Q6qfe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fLg/OiAzsgYi8rmnQ1GK0HZ/ODHHg+6IuU+Q/N9t50I=; b=aH+Xn73pRnS6ptSX81+KyXFSaU
	gkSNMfzIun3jmnHA8mbbXDgmVdW8NdEdLeQb8E5wIWSQYlXTlzeYvskBWBy9Q2X902y4hK9Lm1ut9
	QeTE4Ul+A86QWfSZeHYr72U79HeX+dvfobk/i89yZ0oR2/x1tppQu+eo+q692ENHJ4nNmKmgf3cxh
	aBINpvagXXm/bRXSLkoQsi7kxMMry8K5KfdhidQJKChxy3lG9A44QZus63yaX+k6TLg4CyA8pWT0i
	HyhZbFBWSWg50UjpWKucYEctCWJIDU4oriiW6ZvVQXlFDnKM3fwRNcQLdczrTrPpct7kFLCnzEig/
	5yHeMA7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xftm7-00000009rZI-3tRF;
	Tue, 22 Dec 2026 06:55:07 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xftm6-00000009rYk-1Dvy
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 06:55:07 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5UxK31144818
	for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 06:55:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	a1rXcn50hajfVuAPJZrUX4iq00+yNRidQsF/BuQGfeA=; b=ZzAxr8eBDmKBb//3
	SHPeBfTQSkg7xlMGjt6WaPvMsDHDQ8+e+ZliDZpUEi/xNip5cLR3eKqzU0vucsJN
	LijIDTRmPHP0AM+p/o5DY+mRoXiJERIZqenA+znGFr0dN0o8FSqYftYLXtyaWZFW
	/x8egcnzK4AakYsnFjwLP/Erwp6nZEkFgE18IhZOTL9i4DQ4mCLs3FPRSLKqZbPp
	zMP/I+izAqI2sfbI+T5kmhrN1zE/1dIYuxx2qcp6ADAdQm0pSmmhZcWcggyxPBkQ
	160Fe9c407dvOCPrpvJk5AubgpI2Dy5LLLnA4VA4dNi81T5mUJcHzIZlTxsq6OdY
	CA9gqQ==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnhjyv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 06:55:05 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b7ce30b338so7809157b3.2
        for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 22:55:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797922504; cv=none;
        d=google.com; s=arc-20260327;
        b=O0Fcplri/7oPJeatcddwEg8x+9jxNoqvGvl7tUoAzLTKMuoVeeHa9ji/lnaA5x1o++
         32vWk26YIK4D/9T8aGN7b6SnardumKiPZJqwudiF53NFextiL95oOWaxvENA+zhNSJvb
         1/+NHWf1tiIrlIteMbNCB1Ftee7gkrAJfaXoMKJhGUIWNcUjy6PWaRbKVXNLX5O3ks6u
         8S5AsGfSFSLBCZyqxFIE2XIx0USMaub1x7tbr6eejDSo/gJo8tRzho7pezsLoO4cWnEP
         QVHEacd6YG3hEt1u7HZZIF25mzoiMOB6K23RsNpDkOBOGCaTIv0mkaoqY+uKhKe2yS+h
         X4ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=a1rXcn50hajfVuAPJZrUX4iq00+yNRidQsF/BuQGfeA=;
        fh=zuEfNXLpW0eGHvHn0Kn100oSJ+IfMZiaRO9JY3quTvo=;
        b=MvuwZW/+KSI3xqFEPXy2y5nblKkukPSKvrfEJVzpELPDpo1UC8WIPQLDYVFJ8TrF2X
         prh4yiyUHP4opU4+C1/mYy+QnTWxx/IN8PY7Yp80qsiQyh4JUdGPhgu6NUFrEB7kH7yy
         NlWdVgxAtjKxIWgYvBck7gxM8aE11DDVmz8MPOx/ZdAjw4fiIN6bOtnbMdNH3URNpmIs
         lpfDN9qeP8i0Wp7bi6MjEgFkY/iy7aP9WeDD1S2SiOnM7ERKceS573kjbSIzmDn+d/oS
         MckwjLrE/uzPwhzI8RxRzj+WOEPmIuI3iAp+VW5Kba80hAQsuCRScU1kCZlRAkIoCMU6
         IcXg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922504; x=1798527304; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a1rXcn50hajfVuAPJZrUX4iq00+yNRidQsF/BuQGfeA=;
        b=BF0Q6qfeNOxky8GjxdccqfUbiXTHXUW1a8qOYUVx5ao8nOHXziF5G1NEK+Rkl8Jgn2
         MaaloXuxiXpOpPaaxiKZuHCUTmaOwJ3VLZuX8dja1O17rfWtoan3BWfFARldDjC6PSMg
         uGX/L5LsCew5egw68RO+IeWPuFgtOWwHLRIh+Uy3me4G5RtAPUTQzQjkzy3UREkhMKbq
         Sp7sBt+7r7rEfOyFSmAhnDGg2sWIabraCFfgLcX1PVIfmMsJIFSGSlbMyiBpwFY81bd1
         Vr/rdl7voK3I8Bfq6x5rTnu8EvEooMSVk57qIyPYMMkgsJLhnTK1t4hvR6mFYs1G+S0V
         Fwcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922504; x=1798527304;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a1rXcn50hajfVuAPJZrUX4iq00+yNRidQsF/BuQGfeA=;
        b=oE+OAGRGFupom94usw2lJg2yNS9WR5j2GeZ41DnG48wVxl2LO0ofe3Wce+udH27UoR
         PRItHMCz3D70NHZfq9paxI9XLU3UpXUrB3mPK2rUJgRwIeejlNy6nU5qFhsJar2p7iSN
         IgkkmPa18/kgRufjct51340httBPE6v8EAxusCmyOm5JDbvAQ/gBObGGWBftsf/4WWEh
         mPDbrhA92o55+SfklQZgiiAjOClRKNrmOlAF+KKo1WYF2TBdU7uo7nNLQyHmnVD8cABO
         otq3dE2TH921PMkPjt06Y9Uc7mtwJtZgh4+YZ/QXrZGi5cXPcGxVtOyn/QRuH4y/9VJg
         2ZnA==
X-Gm-Message-State: AB4q+uElsXalofhAHNF3aPawegJzByEAxJdzT3itspm8MPJL1PmKWToi
	3qCW33rlshHYYnfVF8Ga2LY/ZdO6/AzXOMV/aHcjeNYSNPoShdgfxlre3FHQHf0Ixz7rTe9/gPe
	Y02PobX80kODBbMtTTwbbWDWKBZGQCQ1+k4pW7UK7vWCerjXittvdhd2ItwJo/XgIayPpyFEflm
	j8hH9dPqJ6RF7wTzh3Y+i9l9wYZ0/QRFV30a0vvaszr7I=
X-Gm-Gg: AZFdTZflFc0eGBD1phDn5O696ia2uPnBEt8goH29g+God4oBF4WKyVwHqS5ACS7sFuX
	F7YP1B0ypl65Zkt0cNzaomu9VHWn+y+vwJblvLEa16rlKTzs58WuckbG7f05RcgSLZbLl0HeGc2
	osPvz2PVttqS/xbu8CxQ0JH8YThXIxVVp92QmdFgFbhDnWz+EJDbjeWYyts9RKO52QZKNl
X-Received: by 2002:a05:690e:d4e:b0:681:e141:b0ec with SMTP id 956f58d0204a3-6820ebde08fmr226813d50.117.1797922504300;
        Mon, 21 Dec 2026 22:55:04 -0800 (PST)
X-Received: by 2002:a05:690e:d4e:b0:681:e141:b0ec with SMTP id
 956f58d0204a3-6820ebde08fmr226805d50.117.1797922503901; Mon, 21 Dec 2026
 22:55:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
 <20261221-qcom-sgmii-scmi-sa8797p-v2-2-f018169fd1ae@oss.qualcomm.com> <sashiko-outbox-281181@kernel.org>
In-Reply-To: <sashiko-outbox-281181@kernel.org>
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:54:52 +0800
X-Gm-Features: Aa3M54rTKjLhJtW48i_e7SpHxN2drxdEjbZaYbxCnRDgQB5appP0wUmqMAL1rm8
Message-ID: <CALEwO=kimfViW9AJ4RmsnYm2gwrhmSiUw8VLNgLhtX0U06iSnQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] phy: qcom: sgmii-eth-scmi: switch from OPP to
 performance domains
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com, Manivannan Sadhasivam <mani@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
X-Proofpoint-ORIG-GUID: wABOjOB4JBdRWcbqbKZWCtbb-5AcY1E9
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b2a1ec9 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=vVg8k97m062owegCYpIA:9 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX54p6I+jkw6qS
 NgUgINZl3bBLom1mGASH8Fa0MTMilmJQWwVwubv9wnwDC297PwhiFW5YvzXbUZo80QOHI66CVMM
 tvZCeLtVvimcUoVUuktwwnndcPiUdX4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX4wEFJAV7uQYi
 0Cu6+WJjaNdQzVTgwnTXAz8j5ztPEvFtTrQVTVTLs6X7MQcQuw6zASFvn0EKgVytzFWrMEWFD/d
 GrHaACJsDQdewKncSLz9rJ8ipsXfw8TdwRTJx3ChJyRG0BjxV2Y24mrf7V3JqEPUPv22fZ6Zvul
 W1Fwk8VbSep5aPreNS/1ArFPtZdUkwh1neuPrh/SWJXUsSlkAl9sCrMd4gVX+qFhp6TDMmH+uh6
 z7s6c169IMsKIHex+6cUeIazCdx2DeRx8c8T66Jg6QtC1GGLpbsv1pALUigmBHNlT+UuaE+Lu9y
 8bMb6UE51KDZBL3SDZO/Bje2WKgnox9V3YdgtIdJDUKheJkHNlyBAMfHzK14LdEdWc3gbcQF6rH
 KxPAaFGQsXDQiGnOvJGoLmFfgDnzaQY2H4VRXK0KpHoQ3D+PB7U8wgghajCymFOQWdXrryN6xmQ
 W4TfOhsEaZSz6IDn0Zw==
X-Proofpoint-GUID: wABOjOB4JBdRWcbqbKZWCtbb-5AcY1E9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220017
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_225506_362075_C831AF1F 
X-CRM114-Status: GOOD (  22.79  )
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBEZWMgMjEsIDIwMjYgYXQgNDowNeKAr1BNIDxzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
PiB3cm90ZToKPgo+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkg
cmV2aWV3IGZvdW5kIDEgcG90ZW50aWFsCj4gaXNzdWUgdG8gY29uc2lkZXI6Cj4gLSBbTG93XSBw
aHk6IHFjb206IHN5bnRoZXRpYyBpbmNvbXBsZXRlIGRldl9wbV9kb21haW5fbGlzdCBpbiBwcm9i
ZSgpCj4gLS0KPgo+IGNvbW1pdCAyMDIyY2FkMmQzZjdhZjI3OGI4OWUwNThkNGM1MzRiZGNlMzFm
ZGZkCj4gQXV0aG9yOiBKaWNoYW8gWmh1IDxqaWNoYW8uemh1QG9zcy5xdWFsY29tbS5jb20+Cj4K
PiBwaHk6IHFjb206IHNnbWlpLWV0aC1zY21pOiBzd2l0Y2ggZnJvbSBPUFAgdG8gcGVyZm9ybWFu
Y2UgZG9tYWlucwo+Cj4gVGhpcyBjb21taXQgcmVwbGFjZXMgdGhlIE9QUCBBUEkgaW4gdGhlIFF1
YWxjb21tIFNDTUkgU0dNSUkgUEhZIGRyaXZlcgo+IHdpdGggZ2VucGQgcGVyZm9ybWFuY2Ugc3Rh
dGVzIGFuZCBhZGRzIHBvd2VyX29uL3Bvd2VyX29mZiBjYWxsYmFja3Mgc28KPiB0aGUgZHJpdmVy
IGNhbiBzdXBwb3J0IFNvQ3Mgd2l0aCBtdWx0aXBsZSBwZXJmb3JtYW5jZSBkb21haW5zLgo+Cj4g
PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20tc2dtaWktZXRoLXNj
bWkuYyBiL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXNnbWlpLWV0aC1zY21pLmMKPiA+
IGluZGV4IDgxYmVkNTcwMmJjMTcuLmJkNGVkMGY4OTZjNjEgMTAwNjQ0Cj4gPiAtLS0gYS9kcml2
ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1zZ21paS1ldGgtc2NtaS5jCj4gPiArKysgYi9kcml2
ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1zZ21paS1ldGgtc2NtaS5jCj4KPiBbIC4uLiBdCj4K
PiA+ICsgICAgIGlmIChjZmctPm51bV9wZHMgPT0gMSkgewo+ID4gKyAgICAgICAgICAgICAvKgo+
ID4gKyAgICAgICAgICAgICAgKiBUaGUgZGV2aWNlIGNvcmUgaGFzIGFscmVhZHkgYXR0YWNoZWQg
dGhlIHNpbmdsZSBwZXJmb3JtYW5jZQo+ID4gKyAgICAgICAgICAgICAgKiBkb21haW4gYmVmb3Jl
IHByb2JlLiBXcmFwIGl0IHNvIHRoZSByZXN0IG9mIHRoZSBkcml2ZXIgY2FuCj4gPiArICAgICAg
ICAgICAgICAqIGFsd2F5cyBhZGRyZXNzIHRoZSBhY3RpdmUgZG9tYWluIHRocm91Z2ggcGRzLT5w
ZF9kZXZzW10uCj4gPiArICAgICAgICAgICAgICAqLwo+ID4gKyAgICAgICAgICAgICBpZiAoIWRl
di0+cG1fZG9tYWluKQo+ID4gKyAgICAgICAgICAgICAgICAgICAgIHJldHVybiBkZXZfZXJyX3By
b2JlKGRldiwgLUVOT0RFViwKPiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAibm8gcGVyZm9ybWFuY2UgZG9tYWluIGF0dGFjaGVkXG4iKTsKPiA+ICsKPiA+ICsg
ICAgICAgICAgICAgcHJpdi0+cGRzID0gZGV2bV9remFsbG9jKGRldiwgc2l6ZW9mKCpwcml2LT5w
ZHMpLCBHRlBfS0VSTkVMKTsKPiA+ICsgICAgICAgICAgICAgaWYgKCFwcml2LT5wZHMpCj4gPiAr
ICAgICAgICAgICAgICAgICAgICAgcmV0dXJuIC1FTk9NRU07Cj4gPiArCj4gPiArICAgICAgICAg
ICAgIHByaXYtPnBkcy0+cGRfZGV2cyA9IGRldm1fa2NhbGxvYyhkZXYsIDEsIHNpemVvZigqcHJp
di0+cGRzLT5wZF9kZXZzKSwKPiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIEdGUF9LRVJORUwpOwo+ID4gKyAgICAgICAgICAgICBpZiAoIXByaXYtPnBk
cy0+cGRfZGV2cykKPiA+ICsgICAgICAgICAgICAgICAgICAgICByZXR1cm4gLUVOT01FTTsKPiA+
Cj4gPiAtICAgICByZXQgPSBkZXZtX2FkZF9hY3Rpb25fb3JfcmVzZXQoZGV2LCBxY29tX2R3bWFj
X3NnbWlpX3BoeV9zY21pX2Ryb3BfbGV2ZWwsIGRldik7Cj4gPiArICAgICAgICAgICAgIHByaXYt
PnBkcy0+cGRfZGV2c1swXSA9IGRldjsKPiA+ICsgICAgICAgICAgICAgcHJpdi0+cGRzLT5udW1f
cGRzID0gMTsKPiA+ICsgICAgIH0gZWxzZSB7Cj4KPiBbU2V2ZXJpdHk6IExvd10KPiBTaG91bGQg
dGhlIGRyaXZlciBiZSBtYW51YWxseSBhbGxvY2F0aW5nIGFuZCBwb3B1bGF0aW5nIGEgcGFydGlh
bAo+IHN0cnVjdCBkZXZfcG1fZG9tYWluX2xpc3QgaGVyZT8KPgo+IHN0cnVjdCBkZXZfcG1fZG9t
YWluX2xpc3QgaXMgb3duZWQgYnkgdGhlIFBNLWRvbWFpbiBjb3JlLCB3aGljaCBidWlsZHMgaXQK
PiBpbiBkZXZfcG1fZG9tYWluX2F0dGFjaF9saXN0KCkgYW5kIGV4cGVjdHMgdmFsaWQgb3BwX3Rv
a2VucyBhbmQgcGRfbGlua3MKPiBpbiBkZXZfcG1fZG9tYWluX2RldGFjaF9saXN0KCkuICBUaGUg
c2luZ2xlLWRvbWFpbiBwYXRoIGxlYXZlcyBib3RoIE5VTEwKPiBhbmQgYWRkcyB0d28gZXh0cmEg
ZGV2bSBhbGxvY2F0aW9ucyBzb2xlbHkgdG8gaW5kZXggcGRfZGV2c1swXS4KPgo+IE91dHNpZGUg
cHJvYmUoKSwgdGhlIGRyaXZlciBuZXZlciByZWFkcyBudW1fcGRzLCBwZF9saW5rcywgb3Igb3Bw
X3Rva2Vucy4KPiBVc2luZyBwcml2LT5wZHMgPyBwcml2LT5wZHMtPnBkX2RldnNbcHJpdi0+YWN0
aXZlX3BkX2lkeF0gOiBkZXYgKG9yCj4gc3RvcmluZyBhIHN0cnVjdCBkZXZpY2UgKipwZF9kZXZz
IHBvaW50ZXIgaW4gcHJpdikgYXZvaWRzIGJvdGgKPiBhbGxvY2F0aW9ucyBhbmQgbGVhdmVzIHN0
cnVjdCBkZXZfcG1fZG9tYWluX2xpc3QgdG8gdGhlIFBNIGNvcmUuCj4KCkFncmVlZCwgdGhlcmUn
cyBubyBuZWVkIHRvIGJ1aWxkIGEgZGV2X3BtX2RvbWFpbl9saXN0IGZvciB0aGUgc2luZ2xlCmRv
bWFpbi4gSSdsbCBkcm9wIGJvdGggYWxsb2NhdGlvbnMgaW4gdjMuIFRoZSBkZXZpY2UgaXMgbmVl
ZGVkIGluCnBvd2VyX29uKCksIHBvd2VyX29mZigpIGFuZCBhcHBseV9zdGF0ZSgpLCBzbyBJJ2xs
IHB1dCB5b3VyIGV4cHJlc3Npb24KaW4gYSBzbWFsbCBoZWxwZXIgaW5zdGVhZCBvZiByZXBlYXRp
bmcgaXQgaW4gZWFjaCBvZiB0aGVtLgoKQmVzdCBSZWdhcmRzLApKaWNoYW8gWmh1CgotLSAKbGlu
dXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
