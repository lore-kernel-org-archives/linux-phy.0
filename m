Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39356606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 06:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xb0Nr1Ch;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lImMc37U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fHGbZAQmFs/dyhDMAR7fG0HMGNfDQ/8fckhyTDb32R0=; b=Xb0Nr1ChKj3pVcN4OHoenpYw49
	aaM97dOYWoyoa6NbOUQ6backZgRmXLyGewJ4aaEhU+vHbRnIJK5nBl9FnAGq2pklMW5Fsi1//z4+9
	e7d/87jt3d6vYCUAf4adtK8XsJYWJ5uRejOlvZMjBWwa2YTnrBSJjgBPgBIsseskMiMU5pSfApn3B
	d9UgZdup/EG77QHVtokE4AbITDjFEWhuj6Cr6uAS5/659ZtsJeGKfAay0H4hOxue6nbd6SqEeLxdj
	SofZcTsLralUAaS7yzADlqnf2pfev10BeeAxkfC1OA9NcsMmojkUDPvf4s7F7VNWOnX2wP1tswyqN
	GgGFTc7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5I7-0000000FslC-44u4;
	Thu, 17 Dec 2026 06:48:39 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5I6-0000000Fsl1-0bva
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 06:48:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E1F41448F0;
	Thu, 17 Dec 2026 06:48:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 926BA1F00936;
	Thu, 17 Dec 2026 06:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797490117;
	bh=PeDdEuqDdEMp5u740ljOvO1FJ8zRFiClV+pnOir/LTg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lImMc37UcZt7x/B+z7Y5/WMFXYkwxWb9bOwnBUSMAzrjjSpIW+n3Smv9Hv35crVk3
	 dP7w68WFc02bnmmksxASvawfrXmxTCFoZcUMyfyrJmWaWL9Uld3H4XjQyJSuf3E+PZ
	 d3nIjJ7Eq95gs1QY3BI9IrwuMXkkDpox2tBTJM0wTRf07sy1IFZbG08VAt81QthnaG
	 G30/zXvDRy71HJ92gGzMPNhqKgguMhOOXnL1Iar/mjbB91NCe/61rTa1FQbhSzCzvO
	 b8Qiouulw2hAMbhIH8gRlJ2/CTwcUN4fduLVmSVCRCzJxcsJOKa/x+tvGXI3cqpmw3
	 zV+53u/bN/m/A==
Message-ID: <sashiko-outbox-274625@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 06/10] phy: qualcomm: qmp-combo: Add v8 pre-emphasis
 table for Glymur
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261217-glymur-phy-v3-v8-6-404b959b4d03@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v8-6-404b959b4d03@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:48:37 +0000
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBxdWFsY29tbTogY29t
bWl0IG1lc3NhZ2UgY29udHJhZGljdHMgcHJlX2VtcGhhc2lzX2hicl9yYnIKICBkaWZmCi0tCgpj
b21taXQgNzQwZTA0YjMyYzNmZGNlY2NiYjVlOTFhMWQ5ZmY5ZTY4NTAwN2I2YgpBdXRob3I6IFJp
dGVzaCBLdW1hciA8cml0ZXNoLmt1bWFyQG9zcy5xdWFsY29tbS5jb20+CgpwaHk6IHF1YWxjb21t
OiBxbXAtY29tYm86IEFkZCB2OCBwcmUtZW1waGFzaXMgdGFibGUgZm9yIEdseW11cgoKVGhpcyBj
b21taXQgYWRkcyBxbXBfZHBfdjhfcHJlX2VtcGhhc2lzX2hicl9yYnIgYW5kIHdpcmVzIGl0IGlu
dG8KZ2x5bXVyX3VzYjNkcHBoeV9jZmcgYXMgdGhlIHByZV9lbXBoYXNpc19oYnJfcmJyIHRhYmxl
LgoKPiBXaXRob3V0IHRoZSBjb3JyZWN0IHY4IHByZS1lbXBoYXNpcyB0YWJsZSB0aGUgZm9sbG93
aW5nIGlzc3VlcyBjYW4gb2NjdXI6Cj4gLSBMaW5rIHRyYWluaW5nIGZhaWx1cmVzIG9yIGluc3Rh
YmlsaXR5IGF0IGhpZ2hlciByYXRlcyAoSEJSMi9IQlIzKQo+IC0gSW5jb3JyZWN0IExGUFMgc2ln
bmFsaW5nIHRpbWluZywgcG90ZW50aWFsbHkgYnJlYWtpbmcgVVNCMytEUCBjb21ibwo+ICAgbW9k
ZSBlbnRyeS9leGl0CgpbU2V2ZXJpdHk6IExvd10KRG9lcyB0aGlzIGNvbW1pdCBtZXNzYWdlIGFj
Y3VyYXRlbHkgZGVzY3JpYmUgdGhlIGltcGFjdCBvZiB0aGlzIGNoYW5nZT8KCnFtcF9jb21ib19j
b25maWd1cmVfZHBfc3dpbmcoKSBvbmx5IHVzZXMgY2ZnLT5wcmVfZW1waGFzaXNfaGJyX3JiciB3
aGVuCmRwX29wdHMtPmxpbmtfcmF0ZSA8PSAyNzAwIChSQlIvSEJSKS4gIEhCUjIgYW5kIEhCUjMg
dXNlCmNmZy0+cHJlX2VtcGhhc2lzX2hicjNfaGJyMiwgd2hpY2ggZ2x5bXVyX3VzYjNkcHBoeV9j
ZmcgbGVhdmVzIHVuY2hhbmdlZC4KClRoaXMgdGFibGUgaXMgYWxzbyBvbmx5IHdyaXR0ZW4gdG8g
dGhlIERQIFRYIHBvc3QtZW1waGFzaXMgcmVnaXN0ZXJzCihRUEhZX1RYX1RYX0VNUF9QT1NUMV9M
VkwpLCBzbyBpdCBkb2VzIG5vdCBhZmZlY3QgTEZQUyBzaWduYWxpbmcgdGltaW5nIG9yClVTQjMr
RFAgY29tYm8gbW9kZSBlbnRyeS9leGl0LgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBz
Oi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxNy1nbHltdXItcGh5LXYzLXY4LTAtNDA0
Yjk1OWI0ZDAzQG9zcy5xdWFsY29tbS5jb20/cGFydD02CgotLSAKbGludXgtcGh5IG1haWxpbmcg
bGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
