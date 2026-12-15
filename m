Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26DA606A31F
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 17:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t8qdKWo5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuxZjShl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FvmrmzP0Txk8RRxTEQjaXIgJLlA9xoF8cTjYM3Ofnqg=; b=t8qdKWo5XWE9eFb7ED0wFAEGCI
	62rijSavSXPqhlEaYz2ZalP1go7Umz5/CZbqlspbLUn/kHbc2vbLTiIb747gocv9n1u8hYJ4RXhiC
	LilYW5BaQ3qikum8xkdCQb32FbTLdRNsW72wSjEh1bCjCj0xa05/ao2wZr1a/39bTLaMxFPVRaA56
	mRk+6Qn7CJhrPOCJCCQPttnHLHIuZlATaFpF5RBjdxsBEIatYSu9Hh54bUn/K6c+60bDmEmvjAKBW
	KzMDQQc1/K+5etEiGbf3+rRaG5N6ydsppKU8/m2yWDAx+A50MCU3DAEwZECwChyNWONCLUW9I4xTW
	vousBoTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWNK-0000000BHIH-35MG;
	Tue, 15 Dec 2026 17:31:42 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWNI-0000000BHI0-47eP
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 17:31:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F2E3060EEF;
	Tue, 15 Dec 2026 17:31:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BFFE1F01564;
	Tue, 15 Dec 2026 17:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355899;
	bh=yHgQUWQlbqOx/9JuaPE2hWjKGyrX34F4AShtLxeXjxU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OuxZjShlSQnt93XVRj5iUc75b3WwMBs+nTZNr/ZS4kfYTLRnRmHeB73PnqO49DMCd
	 87HHzkN+ZK4DEg+kjQUxhPLdqyoxFzdVqUjxxvt8Wg/q7uZ9v97xB8WyaDAlKzuoXV
	 TI6namtVR8l+/eeRDto3Tnh8j5vExzWCeiupHSMkFQic1HXbYPetyIx/D+R75LiZh1
	 z4G6O85rr1/q7gxcyXd7IV516O3nnIz+NJIgO7GIOsNUV22HsOxoUEj5ZXiLleBXZo
	 bDmzrbLoUIkDKdolfxQAg3aK1eLhW5j2jk4daCLWj3Fw0e65UG21qbI9RlSlD4A93O
	 M6ibewc3nkqFg==
Message-ID: <sashiko-outbox-271165@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/14] dt-bindings: phy: qcom,ipq806x-usb-phy-hs:
 document the MSM8974 HS PHY
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261215-msm8974-usb3-v2-1-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-1-355309fd8af2@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:31:39 +0000
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZHQtYmluZGluZ3M6IHBo
eTogcWNvbSxtc204OTc0LXVzYi1waHktaHMgb21pdHMgcmVndWxhdG9yCiAgc3VwcGx5IHByb3Bl
cnRpZXMKLS0KCmNvbW1pdCA3MWE0ZGU0NzMwMzhkYTE0YzY2YTc4MTcyNWI5NmY3OThiMDYwNjAz
CkF1dGhvcjogRG1pdHJ5IEJhcnlzaGtvdiA8ZG1pdHJ5LmJhcnlzaGtvdkBvc3MucXVhbGNvbW0u
Y29tPgoKZHQtYmluZGluZ3M6IHBoeTogcWNvbSxpcHE4MDZ4LXVzYi1waHktaHM6IGRvY3VtZW50
IHRoZSBNU004OTc0IEhTIFBIWQoKVGhpcyBjb21taXQgYWRkcyB0aGUgcWNvbSxtc204OTc0LXVz
Yi1waHktaHMgY29tcGF0aWJsZSB0byB0aGUKcWNvbSxpcHE4MDZ4LXVzYi1waHktaHMgRGV2aWNl
dHJlZSBiaW5kaW5nIHNjaGVtYSBhbmQgdXBkYXRlcyB0aGUgdGl0bGUuCgo+IGRpZmYgLS1naXQg
YS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcGh5L3Fjb20saXBxODA2eC11c2It
cGh5LWhzLnlhbWwgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcGh5L3Fjb20s
aXBxODA2eC11c2ItcGh5LWhzLnlhbWwKPiBpbmRleCAzNTI5NmM1ODhlNzgzLi5kZTZmOTQ5OTdk
NWUyIDEwMDY0NAo+IC0tLSBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkv
cWNvbSxpcHE4MDZ4LXVzYi1waHktaHMueWFtbAo+ICsrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNl
dHJlZS9iaW5kaW5ncy9waHkvcWNvbSxpcHE4MDZ4LXVzYi1waHktaHMueWFtbAoKWyAuLi4gXQoK
PiBAQCAtMTYsNyArMTYsOSBAQCBkZXNjcmlwdGlvbjoKPiAgCj4gIHByb3BlcnRpZXM6Cj4gICAg
Y29tcGF0aWJsZToKPiAtICAgIGNvbnN0OiBxY29tLGlwcTgwNngtdXNiLXBoeS1ocwo+ICsgICAg
ZW51bToKPiArICAgICAgLSBxY29tLGlwcTgwNngtdXNiLXBoeS1ocwo+ICsgICAgICAtIHFjb20s
bXNtODk3NC11c2ItcGh5LWhzCj4gIAo+ICAgICIjcGh5LWNlbGxzIjoKPiAgICAgIGNvbnN0OiAw
CgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxkIHFjb20sbXNtODk3NC11c2ItcGh5LWhzIGFsc28g
YWxsb3cgcmVndWxhdG9yIHN1cHBseSBwcm9wZXJ0aWVzIGZvcgp0aGUgTVNNODk3NCBhbmFsb2cg
VVNCIFBIWSByYWlscz8KClRoaXMgc2NoZW1hIGhhcyBhZGRpdGlvbmFsUHJvcGVydGllczogZmFs
c2UgYW5kIG5vICotc3VwcGx5IHByb3BlcnRpZXMsCnNpbmNlIElQUTgwNnggdXNlcyBmaXhlZCBV
U0IgUEhZIHJhaWxzLiAgT24gTVNNODk3NCwgdGhlIGFuYWxvZyByYWlscwooMS44ViBsNiBhbmQg
My4wNzVWIGwyNCkgYXJlIHNvZnR3YXJlLW1hbmFnZWQgUE1JQyByZWd1bGF0b3JzLCBhbmQgYm9h
cmRzCmxpa2UgcWNvbS1tc204OTc0LXNhbXN1bmctaGx0ZS5kdHMgZG8gbm90IG1hcmsgdGhlbSBh
bHdheXMtb24gb3IgYm9vdC1vbi4KCldpdGhvdXQgc3VwcGx5IHByb3BlcnRpZXMgaW4gdGhlIGJp
bmRpbmcsIE1TTTg5NzQgZGV2aWNlIHRyZWVzIGNhbm5vdApkZXNjcmliZSB0aGVzZSByYWlscyB3
aXRob3V0IGZhaWxpbmcgZHRic19jaGVjaywgc28gdGhlIERXQzMgSFMgUEhZIGNhbiBiZQpsZWZ0
IHVucG93ZXJlZCBvciB0dXJuZWQgb2ZmIGJ5IHJlZ3VsYXRvcl9pbml0X2NvbXBsZXRlKCkgdW5s
ZXNzIGFub3RoZXIKY29uc3VtZXIgaG9sZHMgdGhlbSBvbi4KCkFsbG93aW5nIHRoZSBhbmFsb2cg
c3VwcGx5IHByb3BlcnRpZXMgZm9yIHFjb20sbXNtODk3NC11c2ItcGh5LWhzLCBzaW1pbGFyCnRv
IHFjb20sdXNiLWhzLTI4bm0ueWFtbCwgd291bGQgbGV0IE1TTTg5NzQgYm9hcmRzIGRlc2NyaWJl
IHRoZXNlIHJhaWxzLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5k
ZXYvIy9wYXRjaHNldC8yMDI2MTIxNS1tc204OTc0LXVzYjMtdjItMC0zNTUzMDlmZDhhZjJAb3Nz
LnF1YWxjb21tLmNvbT9wYXJ0PTEKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBo
eUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LXBoeQo=
