Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB16E606A31A
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 16:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=smT+ykvn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDieUFMi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a3pyB9gY5WrqeSB+vlaXUglt5LBZLob4xNhhOfh2StU=; b=smT+ykvnkLa79Q90j5m26/HaRY
	t+sGLcG+Sad7VORcwJllC0ppJHQfnZgmrEQv6jzJ7YWov0Vgjj7wc6QNADYuGbrCy8Ll8wrZ01cgV
	FQpRPHQ+Atwt64ftmMM8QGEmH/0i17uSSKV/TXO5EwHdQxx9cZeFU9CZ/4t6W1LKlGpTKEBA+SP4A
	hwGu7jFTc+Uf57T5nRMxVJ4dFZOQkMfOzD99fawHlC8v5zCW73oNa06quNNT5PqS1bAleo3/tZSFC
	myUimqGfTOVFNAVc4zVoT3Jz6SYFG4FsZsyeTqrScBW71EtV+CVneHIwGz43NYtgjWIEn+M9nL8FA
	kdNKAqBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPg2-0000000DrtN-2bZx;
	Wed, 23 Dec 2026 16:58:58 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPg1-0000000DrtH-2Cnv
	for linux-phy@lists.infradead.org;
	Wed, 23 Dec 2026 16:58:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4A92341649;
	Wed, 23 Dec 2026 16:58:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAD6D1F000D9;
	Wed, 23 Dec 2026 16:58:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045137;
	bh=zdrPmzKjRnLryDtk21K55PkqnEXkkZSrmMnACty7RL8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lDieUFMiUH9G8PP2Dql4Noz6rWQjxJl2ulgtO+p2x8f73vxYuBG0XD2Z9vLsr94Ja
	 g3EoCINPt6woLdn/Rw7bjATnSqYkccL0FG1CtIHrsCRX96TTTiIf72WNPGcmIAqEjL
	 VJuro0e43+RawC9rGXPGhoXL3uWV5v6u1vZ2Yt0L5HenlCQu+fCFO8zb+u1jiwgO/E
	 /ejqDwC6952oojnCC0+aj576VeZTCVoR8Xzix8aPz8VRyHtmKjObjnWkvaqaARe88c
	 Bh67onh5R98+fVw4+OzdvsZIKHySDr8bfnGxdssg6Gc49f9et26Pq69qciK/nq979m
	 fTgRi6NF0yj4Q==
Date: Wed, 23 Dec 2026 22:28:49 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
	Christian Cortner <ccortner@gmail.com>, Burke Cates <burke.cates@gmail.com>, 
	Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH v2 0/2] phy: qcom: edp: Update v8 programming sequence
Message-ID: <ayv9wldh_7iWeDE-@debian>
References: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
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

T24gTW9uLCBEZWMgMDcsIDIwMjYgYXQgMDE6NTc6MjVQTSAtMDYwMCwgQmpvcm4gQW5kZXJzc29u
IHdyb3RlOgo+IFRoZSBwcm9ncmFtbWluZyBzZXF1ZW5jZXMgaW50cm9kdWNlZCBmb3IgdjggZG9l
c24ndCB3b3JrIG90aGVyIHRoYW4gZm9yCj4gNC1sYW5lIDguMUdicHMuIEZvciAyLWxhbmUgNS40
R2JwcyBsaW5rIHRyYWluaW5nIGZhaWxzIGFuZCBmb3IgMi43IGFuZAo+IDEuNjJHYnBzIFBMTCBs
b2NrIGlzbid0IHJlYWNoZWQuCj4gCj4gVXBkYXRlIHRoZSBkcml2ZXIgdG8gbWF0Y2ggdGhlIGRv
Y3VtZW50YXRpb24gKGFuZCBXaW5kb3dzIGRyaXZlciBmb3IgdGhlCj4gMS42MkdicHMgUExMIHNl
dHRpbmdzKSwgdG8gZ2V0IHBhc3QgdGhlIGxpbmsgdHJhaW5pbmcgb24gbG93ZXIKPiByZXNvbHV0
aW9uIG1vbml0b3JzLgo+IAo+IENoYW5nZXMgaW4gdjI6Cj4gLSBXcml0ZSBzd2luZyBzZXR0aW5n
cyAoRFJWX0xWTCkgdG8gdGhlIGNvcnJlY3QgcmVnaXN0ZXIKPiAtIENvbmZpZ3VyZSBUWCBMQU5F
X09GRlNFVAo+IC0gRmFpbCB3aGVuIGFza2VkIHRvIHBlcmZvcm0gYWZ0ZXItUExMIHdpdGggYSBz
aW5nbGUgbGFuZSwgc2luY2UKPiAgIGV4cGVjdGVkIHZhbHVlcyBhcmVuJ3QgY2xlYXIuCj4gLSBD
b3JyZWN0IGNvbmZ1c2lvbiBiZXR3ZWVuIExET19DT05GSUcgYW5kIExET19DRkcsIG1ha2Ugc3Vy
ZSBMRE9fQ09ORklHCj4gICB2YWx1ZXMgcmF0ZS1zcGVjaWZpYwo+IC0gRHJvcCAweDIwIGJpdCBm
cm9tIExET19DRkcKPiAtIEluaXRpYWxpemUgY29ycmVjdCBEUlZfTFZMIHJlZ2lzdGVycwo+IC0g
Rml4IGJvZ3VzIEFVWExFU1NfQ0ZHMSB3cml0ZQo+IC0gTGluayB0byB2MTogaHR0cHM6Ly9sb3Jl
Lmtlcm5lbC5vcmcvYWxsLzIwMjYwNjIyLWdseW11ci1lZHAtcGh5LXYxLTAtODE0YjQ1MDg5YWM5
QG9zcy5xdWFsY29tbS5jb20vCj4gCj4gU2lnbmVkLW9mZi1ieTogQmpvcm4gQW5kZXJzc29uIDxi
am9ybi5hbmRlcnNzb25Ab3NzLnF1YWxjb21tLmNvbT4KClJldmlld2VkLWJ5OiBNYW5pdmFubmFu
IFNhZGhhc2l2YW0gPG1hbml2YW5uYW4uc2FkaGFzaXZhbUBvc3MucXVhbGNvbW0uY29tPgoKLSBN
YW5pCgotLSAK4K6u4K6j4K6/4K614K6j4K+N4K6j4K6p4K+NIOCumuCupOCuvuCumuCuv+CuteCu
ruCvjQoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVh
ZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgt
cGh5Cg==
