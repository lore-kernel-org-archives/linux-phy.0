Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A246606A33A
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 14:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o5dw9xAh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIPXKb+q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Jm3W2TSOTn4S6/CbHUUpfmSmzGwoiak4PJLBk9fHTiQ=; b=o5dw9xAhggksiHGVmbKysF3Dtj
	eC7jNxSyBxmFetlnhHPT5OinZgt8lr3qTo+L6wKDKO6r5rMCesup70kwXEIKFie7ABXh62NssuLfK
	fANFSCrDBrmmLCyFC8Cfn4Cs7O/hUDO/0FV7wImbMt/uDzhiPpymiwvr6EgX0RP6Ld8+yuGVbw25U
	lgRjUKP2CD2ipbxJN6vvmGL42OFiTc4U2oMRSPLfGwI/VtuxM/1h3y8VBTA4N2KhMmFcUrQgFhSUM
	eNJb5EqMpkrYuuIcDPSqO6vhRM/rGbE1NLDeiapr/ShwIC0S5E49zgEcL5kAgzBYGSbRe+SWC5hg2
	st1ih9bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNK8-0000000DdYx-3g7C;
	Wed, 23 Dec 2026 14:28:12 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNK6-0000000DdYc-3A1P
	for linux-phy@lists.infradead.org;
	Wed, 23 Dec 2026 14:28:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 70EBC42EAC;
	Wed, 23 Dec 2026 14:28:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B1A71F000D9;
	Wed, 23 Dec 2026 14:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036090;
	bh=eM0CaXDCnHQxoW90JoXGQ2RfCANKDSxTPnxYoNnqzJ8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GIPXKb+qesi9noFnv2mJ6k6E3I/6BoI8dH+qI07Szp0YMxzeL6ef4lodOvh3nh8jc
	 Ks2+sdKH+3eZDWC286/X2yHKIRvKt802yJGnOicMhoAL97eIuUTrAp01Oxc6gpKahm
	 txxhHUNoedgWJwNq0yyYGoCORX8sO6pKPJl1+58Zjv6KaecY278uKMaFGkVnb8f/vl
	 i9s2gWz4DbPgzHR/inuARX5faACsJ+/s0RD/hOr94zTg+aQOEX2QU7f98A4odRGP1z
	 bhZX0Xjm8QoRdANsJjYJ7EDIK7P+DhD0pjQcGPxJhJqlZRFpGGa0OJz5gbwXik1C6p
	 WLICoEWFaA99w==
Date: Wed, 23 Dec 2026 19:58:02 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Elson Serrao <elson.serrao@oss.qualcomm.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, abelvesa@kernel.org, 
	konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com, linux-arm-msm@vger.kernel.org, 
	linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] phy: qcom: qmp-combo: Fix AON toggle register presence
 check
Message-ID: <ayvaC8JulouWWFUS@debian>
References: <20261202044831.3528405-1-elson.serrao@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261202044831.3528405-1-elson.serrao@oss.qualcomm.com>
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMDEsIDIwMjYgYXQgMDg6NDg6MzFQTSAtMDgwMCwgRWxzb24gU2VycmFvIHdy
b3RlOgo+IFRoZSBkcml2ZXIgZGVjaWRlcyB3aGV0aGVyIHRvIGNsZWFyIHRoZSBBT04gdG9nZ2xl
IGVuYWJsZSBiaXRzIGJ5IHVzaW5nCj4gdGhlIFVTQiBBT04gdG9nZ2xlIGVuYWJsZSByZWdpc3Rl
ciBvZmZzZXQgYXMgYSBwcmVzZW5jZSBpbmRpY2F0b3IuIE9uIFYxMAo+IFBIWXMsIHRoYXQgcmVn
aXN0ZXIgcmVzaWRlcyBhdCBvZmZzZXQgMHgwMCBpbiB0aGUgQ09NIEFPTiByZWdpc3RlciBzcGFj
ZSwKPiBjYXVzaW5nIHRoZSBjaGVjayB0byBldmFsdWF0ZSBmYWxzZS4gQXMgYSByZXN1bHQsIHRo
ZSBBT04gdG9nZ2xlIGJpdHMgYXJlCj4gbmV2ZXIgY2xlYXJlZC4KPiAKPiBBZGQgYSBkZWRpY2F0
ZWQgZmxhZyB0byBpbmRpY2F0ZSB0aGUgcHJlc2VuY2Ugb2YgQU9OIHRvZ2dsZSByZWdpc3RlcnMg
YW5kCj4gdXNlIGl0IHRvIGd1YXJkIHRoZSBjb3JyZXNwb25kaW5nIHJlZ2lzdGVyIGFjY2Vzc2Vz
LiBBbHNvIHJlbmFtZSB0aGUKPiBhb25fdG9nZ2xlIG1hcHBpbmcgYW5kIG9mZnNldHMgdG8gY29t
X2FvbiwgYXMgdGhleSByZXByZXNlbnQgdGhlIENPTSBBT04KPiByZWdpc3RlciBzcGFjZSByYXRo
ZXIgdGhhbiBhIHNpbmdsZSB0b2dnbGUgcmVnaXN0ZXIuCj4gCj4gRml4ZXM6IGVjYTBlNzE3YWFi
MSAoInBoeTogcXVhbGNvbW06IHFtcC1jb21ibzogQWRkIHN1cHBvcnQgZm9yIEhhd2kgU29DIikK
PiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwo+IFNpZ25lZC1vZmYtYnk6IEVsc29uIFNlcnJh
byA8ZWxzb24uc2VycmFvQG9zcy5xdWFsY29tbS5jb20+CgpSZXZpZXdlZC1ieTogTWFuaXZhbm5h
biBTYWRoYXNpdmFtIDxtYW5pdmFubmFuLnNhZGhhc2l2YW1Ab3NzLnF1YWxjb21tLmNvbT4KCi0g
TWFuaQoKLS0gCuCuruCuo+Cuv+CuteCuo+CvjeCuo+CuqeCvjSDgrprgrqTgrr7grprgrr/grrXg
rq7gr40KCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LXBoeQo=
