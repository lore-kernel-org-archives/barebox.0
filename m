Delivery-date: Mon, 14 Dec 2026 15:34:16 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd784-001uqJ-21
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 15:34:16 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id DF2EC2021DB
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 15:34:15 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="L7xprdq/";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DS4tV1mR;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797258856;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=aTgHbpm+mzU6oHeAUSsteqBoMJ1JWdSmCfTSOzCitW8=;
	b=QQMLtAPFxdTXfaBiYn0h741svV17CYDnKWMabWiHMH5X5Bmp0mLlDiCPEzuj4Rn0vtPjhu
	S0npgFXME2fkTdzwi02ooXqbDZU3rRFsdHEnCNOVjvUuzyN607qO6rLvbEwP215sgg7KDf
	LaNvsu2nbjVB8+EbX+0Dqk5006thCeVrv+BskRdOg561CbCSuF+sGLs/yFsNBa2oJvdI9f
	FR80RUve1ft2ZTR38Y+NpITNJ1Ayz3fYIJ+TWLG/3KThwYJCLWR/i6I77X3nCULmk64wUT
	b+mJZXid9SaafOLzD0qTNq4muOhgtO3wGJTDHuYtMom3zwPPxJwO73GkU6LnWQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="L7xprdq/";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DS4tV1mR;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797258856; a=rsa-sha256;
	cv=none;
	b=I0CTk6c4XMmXfU2LBJSfWfMGh5KY0P/uK8YbY+F5WKkPnrVXFUdYtPicZEkPyMzVw4h66Z
	q+8pFIG+ghFE0Yh7U+GK8FrCsHTd+wv41xbO+jtsYHikXX6adHDs2UqOcQJpQnKVSr88Cp
	9YyGVO5s+8wUiUifoDeXeIAzL87h6HCNBe5oXw9CL4+gUpeaqUUWkTwZ5/XWcnFT8FhP0u
	EdlOYOCjx24kFBkH5ovqyCurqFb6kcXX7+/Nx/DwPwoQ2dKmR54KBYq+08ccMyqUjAAoMJ
	RX8EXguTTMbycvjkBYmAil1TapVMFK2wnsFvibMefDDzZc2aODLbQW8UCP1tZQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aTgHbpm+mzU6oHeAUSsteqBoMJ1JWdSmCfTSOzCitW8=; b=L7xprdq/8VVEVC
	2bHz2wvLRFnxggsNzz4+pC+mi5vFMXLr2t5XgvF7Dkrezq2Ni1Uv3lbd6zOkHXs4u2z61LNcCQyJ5
	lkkD8M1EOvDywuCvMZE32ucTm2dfCJVaaIBirjugFtQV65j3pY/zxxgAFUz+mtNpUeogrRxE4wbac
	0ACM5YDsqVhkEfm4A62BvnETQrpCThPSBH/7GI6mMgNvX/nUPmrbfLPqNWBfccHAXb7vHtTs9eMol
	+JGFsQnIGWC2c0maloHuoY0tj/Ap9BXqVenrXARzwAg9z4nuxQUtOr1gdgBRBwAv/BCbCSBj+WRd5
	2JP+JLzPvqHHwsz5P1sQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6qa-00000007nS6-2N3t;
	Mon, 14 Dec 2026 14:16:12 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6qY-00000007nNy-0XT7
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 14:16:11 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4a9be758734so1806498f8f.1
        for <barebox@lists.infradead.org>; Mon, 14 Dec 2026 06:16:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257768; x=1797862568; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aTgHbpm+mzU6oHeAUSsteqBoMJ1JWdSmCfTSOzCitW8=;
        b=DS4tV1mRYo/yquwsSWXoaKReHRyQ2AH3pH0dpgMrAnsgeYvzyBISD5VrncDjQctF6M
         x+RL/LSo9ELNBEhiDP5iHz5e/jIrS8OtLIlRVBmVJukzGKIsJgggFDmy7G/mbyoyTOzy
         MwG8fuZ44Ly7LxkWJRokKrb+MTxTlVhPWKw3dlHqrmpHU1Ags1eTRqitK3hyAtlwPFlL
         pzp7LksnJ9ao9KW0mzDG/hRdsUiQl7Z/Bc7UzCXUW0F5cf9kJ8FdSdGvKRF6Vk+d8fsj
         yygnzsaFr+12jsU2d+RXQPm9Z9+nF5Cr2wCaYDa+n6xllvOU3qyZrQ5A8a1SIfwKkx1V
         umqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257768; x=1797862568;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aTgHbpm+mzU6oHeAUSsteqBoMJ1JWdSmCfTSOzCitW8=;
        b=l9gCo1rvpXh1f3eiVaaQSiR6fwPvk7jb+2Wjp3okXDXXyyYshTcOT3rmHgipYK7r8Q
         MtI6fFk9Tr1bZFPLkPXFunbptV7f2uUvT0GFueEBGqv7m07a3etfCkVmTFwyVcvQMnqg
         AcU9A71emV+kKETCGKlPwJoL+O/uYsUKHr+B9iK+tGyf3+Vesf0NnDg6Zqq5uxZxvDc/
         0+kgUIDmJdPhMz0N6KxkoRIclQaL5t86z4ImYM1cQUt8QjR0gwf9VIQ2sI/dwrsSGGFJ
         +ywkVuRgTTYLZi1Mk2rFPG6ylAyVQDex2m7h57PsO+veJKw8dV+4bTov71A9ao+QzWoj
         gc9g==
X-Gm-Message-State: APuU4Z891W5Cft/ej3qiTNaDJFruhsT3XSvAsZb8TKxdj+5cLxvR/I9s
	lYnQMIu3Yy1/Z/5ZTiSfipiJMZkW2D/jDrC+pAP+R7m/YGgpMJbnxpP0HrKOD4nv3l4=
X-Gm-Gg: AZFdTZdqxuK5hze1+hVCtXNeMq5uSaLkg7LlXzIpy5LukYAjBcSMXoHgU+zWVV4NLrG
	QF3JjuVwUQtWk32dXIuoGJqVtQCt65VEKga7VtGxNAseY4IEyFjnckwnExuyl//uZwiMqZ26cCG
	tC50U8aPMuEjFAEmPmVG1X2xsgIqWgSW2UWCsS/SrkqZkB4H3BL1n4bk9lyA/UQ75VBtFqYIJ3w
	whKKyZgROJULiv+Fhd6JwB2dGqj4H8Ty565VopiJhw0qPvBlN0w2uxIWleFQS5hIAMnQzutnp0r
	7H/snD4wdNwPMJ6forRUHsWVaQWuV/sTq89UsoRNhTCVk6WUkPL1vOyhvED0aYEGnD6+cPsCtTP
	PX1EtknX9IytH+LcyDHd5J8jGC75BnjAMWIDiXcgOu3gFnzGSdMOwvmBA+NyuuVOaD1JEXL366T
	79oJ/tX6EL1Ywm/Jtiu/zcraAXWTW3nZMflUBdsffAyt4oGu2Wztx1lZHLSW9hM4s2puFaEeOgi
	j5GqSAnn2NucXgm7DU6TIJLUgO8x6dlXon3yOp202BQzHjbMOcBy55hxYUACZHRtRbZCgwk96Ld
	ajXOuZVFv7yNFZMB01uIoPTxZ7bmyyx6YewGH9zWDgHayvV2v9Jh2VyNlEJUYmJGYF/TFQ==
X-Received: by 2002:a05:600c:4708:b0:4bb:be79:27 with SMTP id 5b1f17b1804b1-4bc34d6e7a9mr132445995e9.29.1797257768073;
        Mon, 14 Dec 2026 06:16:08 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm1527025e9.8.2026.12.14.06.16.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:16:07 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 4/8] nvmem: consumer: make the disabled stub of nvmem_cell_read() return void *
Date: Mon, 14 Dec 2026 17:15:54 +0300
Message-ID: <20261214141558.395767-5-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214141558.395767-1-eagle.alexander923@gmail.com>
References: <20261214141558.395767-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_061610_189485_54AA92B2 
X-CRM114-Status: GOOD (  11.07  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The real nvmem_cell_read() returns a void pointer to a buffer
    of raw bytes, and consumers store it into u8 pointers. The stub used when
    CONFIG_NVMEM is disabled declared the return type as char *, so [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:42c listed in]
                             [list.dnswl.org]
 -0.0 DMARC_PASS             DMARC pass policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Rspamd-Queue-Id: DF2EC2021DB
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	R_MISSING_CHARSET(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	R_SPF_ALLOW(-0.20)[+mx];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_COUNT_THREE(0.00)[4];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::42c:received];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	FORGED_SENDER_MAILLIST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	TAGGED_RCPT(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	MID_RHS_MATCH_FROM(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: ps97o9wp7q5bbdrhreo47pxupn5mfc1g

The real nvmem_cell_read() returns a void pointer to a buffer of raw
bytes, and consumers store it into u8 pointers. The stub used when
CONFIG_NVMEM is disabled declared the return type as char *, so the very
same code compiles cleanly with nvmem enabled and triggers a pointer sign
warning without it.

Return void * from the stub as well, so that the two variants of the
function have the same type.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 include/linux/nvmem-consumer.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/nvmem-consumer.h b/include/linux/nvmem-consumer.h
index efce9bb0e5..d9277bfc92 100644
--- a/include/linux/nvmem-consumer.h
+++ b/include/linux/nvmem-consumer.h
@@ -64,7 +64,7 @@ static inline void nvmem_cell_put(struct nvmem_cell *cell)
 {
 }
 
-static inline char *nvmem_cell_read(struct nvmem_cell *cell, size_t *len)
+static inline void *nvmem_cell_read(struct nvmem_cell *cell, size_t *len)
 {
 	return ERR_PTR(-EOPNOTSUPP);
 }
-- 
2.56.1



