Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 711F9606A31D
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 00:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TpPx9qfa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Urf4HPcM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WujolmwLvNhf8UIkd2Bnsw53Q+plzQmcjJwnFdqWob4=; b=TpPx9qfaon+shfceG6ZeRZi57g
	we2vwb0QwPPDIp7T6dICTF2CotHvqFXIK4UV1M7LU26+UpGvinu/+rRqhsUpCv9vcCi0bwJ6SRXKt
	mPMwHTCBzkssaylwyJH0QuLbCphevG9HKwXqguo1TqtF5/OAYK5Z16awiOwKU0+vyVQtxNFvCFzhZ
	rM/wqCPANC8/y32yBx9deStuO2w3eiD6Uco/ZOL3P/8ZogslV4IoM+fsSvGXICI/+2dDVUUrpiBdr
	koRwo+d/KFvURijO95EgYEPBDEmXCfrFy5bjlMuyyr4QPkA3mPnf42zXSNzWGQSNLLh6ZZ8//nP5+
	keoJ7a0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdd9f-0000000By0D-0QDb;
	Wed, 16 Dec 2026 00:46:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdd9d-0000000By07-2Fth
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 00:46:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AEEEA621E1;
	Wed, 16 Dec 2026 00:46:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06E151F00936;
	Wed, 16 Dec 2026 00:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381960;
	bh=75LRtUDdlZIA/1kDpvsbjCGiwbTXX5/PHvk17u6TCEk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Urf4HPcM7IIg1s66J3IViLXdh+hg4Wl4c4MciJ3IAydaNOLSVgQrrBovrYasClgfS
	 3n3XGInOUvphjWqHrWBeKVkQwWSTgLzzMhd2F7l7L67nVCovTdmEiunb5D6wqJIXnH
	 iFzgQtVlWaMxMW164+XJ24w9VickFDhAJlFT1Es+D1cSec2oMDL7qJsAJi3oye6F/d
	 I3ta4fPsyMK/Fp+pIJVJ2XjXlYSSw+c4ntvQNlnHfkFue8E8Nbv+Bk9M3uRR3A4n9H
	 /zCxL3iDIx8HoAnxdvl9mJLdyCaRx1QtTveTxF6WvTuyP/fkB3jehmYWNut1MReVyq
	 2+oVPJnEwyOGQ==
Message-ID: <sashiko-outbox-271731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 17/18] ARM: dts: qcom: msm8974: add the USB3
 controller and its PHYs
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261216-msm8974-usb3-v3-17-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-17-22f424155c58@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 00:45:59 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gQVJNOiBkdHM6IHFjb206
IG1zbTg5NzQgVVNCMyBQSFlzIGtlZXAgY2xvY2tzIGFjdGl2ZSBhZnRlcgogIFZERENYIGRyb3AK
LS0KCmNvbW1pdCA5ZjExY2E3ODI0MWFjM2YzZThlM2JlNWMwNjliNDkyODBiMzdhMzJlCkF1dGhv
cjogRG1pdHJ5IEJhcnlzaGtvdiA8ZG1pdHJ5LmJhcnlzaGtvdkBvc3MucXVhbGNvbW0uY29tPgoK
QVJNOiBkdHM6IHFjb206IG1zbTg5NzQ6IGFkZCB0aGUgVVNCMyBjb250cm9sbGVyIGFuZCBpdHMg
UEhZcwoKVGhpcyBjb21taXQgYWRkcyB0aGUgRFdDMyBVU0IzIGNvbnRyb2xsZXIgYW5kIGl0cyBo
aWdoLXNwZWVkIGFuZCBTdXBlclNwZWVkClBIWSBub2RlcyB0byB0aGUgTVNNODk3NCBTb0MgZGV2
aWNldHJlZS4KCj4gZGlmZiAtLWdpdCBhL2FyY2gvYXJtL2Jvb3QvZHRzL3Fjb20vcWNvbS1tc204
OTc0LmR0c2kgYi9hcmNoL2FybS9ib290L2R0cy9xY29tL3Fjb20tbXNtODk3NC5kdHNpCj4gaW5k
ZXggZTQwNWNmNzU0YzU3YS4uYmM5MDUyMGQ1MjQ3NCAxMDA2NDQKPiAtLS0gYS9hcmNoL2FybS9i
b290L2R0cy9xY29tL3Fjb20tbXNtODk3NC5kdHNpCj4gKysrIGIvYXJjaC9hcm0vYm9vdC9kdHMv
cWNvbS9xY29tLW1zbTg5NzQuZHRzaQo+IEBAIC00OTcsNiArNDk3LDczIEBAIHNhdzM6IHBvd2Vy
LW1hbmFnZXJAZjkwYjkwMDAgewo+ICAJCQlyZWcgPSA8MHhmOTBiOTAwMCAweDEwMDA+LCA8MHhm
OTAwOTAwMCAweDEwMDA+Owo+ICAJCX07Cj4gIAo+ICsJCXVzYjM6IHVzYkBmOTIwMDAwMCB7Cj4g
KwkJCWNvbXBhdGlibGUgPSAicWNvbSxtc204OTc0LWR3YzMiLCAicWNvbSxzbnBzLWR3YzMiOwpb
IC4uLiBdCj4gKwkJCWNsb2NrcyA9IDwmZ2NjIEdDQ19TWVNfTk9DX1VTQjNfQVhJX0NMSz4sCj4g
KwkJCQkgPCZnY2MgR0NDX1VTQjMwX01BU1RFUl9DTEs+LAo+ICsJCQkJIDwmZ2NjIEdDQ19VU0Iz
MF9TTEVFUF9DTEs+LAo+ICsJCQkJIDwmZ2NjIEdDQ19VU0IzMF9NT0NLX1VUTUlfQ0xLPjsKPiAr
CQkJY2xvY2stbmFtZXMgPSAiY2ZnX25vYyIsCj4gKwkJCQkgICAgICAiY29yZSIsCj4gKwkJCQkg
ICAgICAic2xlZXAiLAo+ICsJCQkJICAgICAgIm1vY2tfdXRtaSI7Cj4gKwkJCWFzc2lnbmVkLWNs
b2NrcyA9IDwmZ2NjIEdDQ19VU0IzMF9NT0NLX1VUTUlfQ0xLPiwKPiArCQkJCQkgIDwmZ2NjIEdD
Q19VU0IzMF9NQVNURVJfQ0xLPjsKPiArCQkJYXNzaWduZWQtY2xvY2stcmF0ZXMgPSA8NjAwMDAw
MDA+LCA8MTI1MDAwMDAwPjsKPiArCQkJcmVzZXRzID0gPCZnY2MgR0NDX1VTQl8zMF9CQ1I+Owo+
ICsKPiArCQkJcG93ZXItZG9tYWlucyA9IDwmcnBtcGQgTVNNODk3NF9WRERDWD47Cj4gKwkJCXJl
cXVpcmVkLW9wcHMgPSA8JnJwbXBkX29wcF9ub20+Owo+ICsKPiArCQkJcGh5cyA9IDwmdXNiM19o
c19waHk+LAo+ICsJCQkgICAgICAgPCZ1c2IzX3NzX3BoeT47Cj4gKwkJCXBoeS1uYW1lcyA9ICJ1
c2IyLXBoeSIsCj4gKwkJCQkgICAgInVzYjMtcGh5IjsKWyAuLi4gXQo+ICsJCXVzYjNfaHNfcGh5
OiBwaHlAZjkyZjg4MDAgewo+ICsJCQljb21wYXRpYmxlID0gInFjb20sbXNtODk3NC11c2ItcGh5
LWhzIjsKPiArCQkJcmVnID0gPDB4ZjkyZjg4MDAgMHgzMD47Cj4gKwkJCWNsb2NrcyA9IDwmZ2Nj
IEdDQ19VU0IzMF9NT0NLX1VUTUlfQ0xLPiwKPiArCQkJCSA8JnJwbWNjIFJQTV9TTURfWE9fQ0xL
X1NSQz47Cj4gKwkJCWNsb2NrLW5hbWVzID0gInJlZiIsCj4gKwkJCQkgICAgICAieG8iOwpbIC4u
LiBdCj4gKwkJdXNiM19zc19waHk6IHBoeUBmOTJmODgzMCB7Cj4gKwkJCWNvbXBhdGlibGUgPSAi
cWNvbSxtc204OTc0LXVzYi1waHktc3MiOwo+ICsJCQlyZWcgPSA8MHhmOTJmODgzMCAweDMwPjsK
PiArCQkJY2xvY2tzID0gPCZnY2MgR0NDX1VTQjMwX01BU1RFUl9DTEs+LAo+ICsJCQkJIDwmcnBt
Y2MgUlBNX1NNRF9ESUZGX0NMSz47Cj4gKwkJCWNsb2NrLW5hbWVzID0gInJlZiIsCj4gKwkJCQkg
ICAgICAieG8iOwoKW1NldmVyaXR5OiBNZWRpdW1dCkNhbiBydW50aW1lIHN1c3BlbmRpbmcgdXNi
MyBkcm9wIGl0cyBNU004OTc0X1ZERENYIG5vbWluYWwgT1BQIHZvdGUgd2hpbGUKdGhlIFBIWXMg
a2VlcCB0aGUgc2hhcmVkIFVTQjMwIGNsb2NrcyBhbmQgYW5hbG9nIHN1cHBsaWVzIGFjdGl2ZT8K
CldoZW4gdXNiMyBydW50aW1lLXN1c3BlbmRzIGluIGhvc3QgbW9kZSwgZHdjM19zdXNwZW5kX2Nv
bW1vbigpIHNraXBzCmR3YzNfcGh5X2V4aXQoKSBhbmQgY2FsbHMgcGh5X3BtX3J1bnRpbWVfcHV0
X3N5bmMoKS4gIFNpbmNlCnFjb21faXBxODA2eF91c2JfcGh5X3Byb2JlKCkgbmV2ZXIgZW5hYmxl
cyBydW50aW1lIFBNIG9uIHRoZSBQSFkgZGV2aWNlLAp0aGF0IGNhbGwgcmV0dXJucyAtRU5PVFNV
UFAgYW5kIGxlYXZlcyB0aGUgUEhZIGNsb2NrcyBhbmQgc3VwcGxpZXMgb24uCgpkd2MzX3Fjb21f
c3VzcGVuZCgpIHRoZW4gZHJvcHMgR0NDX1VTQjMwX01BU1RFUl9DTEsgKDEyNSBNSHopIGFuZApH
Q0NfVVNCMzBfTU9DS19VVE1JX0NMSyAoNjAgTUh6KSBvbmx5IGZyb20gcmVmY291bnQgMiB0byAx
LCB3aGlsZQpSUE1fU01EX1hPX0NMS19TUkMsIFJQTV9TTURfRElGRl9DTEssIGFuZCB0aGUgUEhZ
IHJlZ3VsYXRvcnMgc3RheSBlbmFibGVkLgpnZW5wZF9ydW50aW1lX3N1c3BlbmQoKSB0aGVuIGNs
ZWFycyB1c2IzJ3MgcnBtcGRfb3BwX25vbSB2b3RlLgoKQmVjYXVzZSB1c2IzIGlzIHRoZSBvbmx5
IE1TTTg5NzRfVkREQ1ggY29uc3VtZXIgcmVxdWVzdGluZyBycG1wZF9vcHBfbm9tCmhlcmUgYW5k
IGdjYy1tc204OTc0IGRvZXMgbm90IHZvdGUgZm9yIFZERENYLCBWRERfQ1ggY2FuIGRyb3AgYmVs
b3cgdGhlCm5vbWluYWwgY29ybmVyIHdoaWxlIGJvdGggUEhZcyBhbmQgdGhlaXIgY2xvY2tzIHJl
bWFpbiBhY3RpdmUsIHJpc2tpbmcKaGFyZHdhcmUgaW5zdGFiaWxpdHkgb3IgaGFuZ3MgYW5kIGJs
b2NraW5nIFhPIGFuZCByZWd1bGF0b3IgcG93ZXIgc2F2aW5ncy4KCi0tIApTYXNoaWtvIEFJIHJl
dmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTYtbXNtODk3NC11
c2IzLXYzLTAtMjJmNDI0MTU1YzU4QG9zcy5xdWFsY29tbS5jb20/cGFydD0xNwoKLS0gCmxpbnV4
LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
